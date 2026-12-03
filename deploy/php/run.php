<?php
/* Checks a player's code on server B and streams the result to the browser.
 *
 * POST api/run.php?level=N  with {"code": "...", "tests": [ids] | null, "stopOnFail": bool}
 * answers with Server-Sent Events, exactly as `web/server.py` does. The work is done by
 * `leancraft-run level` on server B, started over ssh (see DEPLOY.md and config.php).
 * Needs proc_open and an ssh program on this server.
 */
require __DIR__ . '/config.php';
$cfg = lcg_config();

function fail(int $status, string $message): void {
    http_response_code($status);
    header('Content-Type: application/json; charset=utf-8');
    echo json_encode(['error' => $message]);
    exit;
}

if ($_SERVER['REQUEST_METHOD'] !== 'POST') fail(405, 'POST only');
$level = (string)($_GET['level'] ?? '');       // 9, or a prefixed id such as T1
$raw = file_get_contents('php://input', false, null, 0, 4 * $cfg['max_code'] + 1);
if ($raw === false || strlen($raw) > 4 * $cfg['max_code']) fail(413, 'That is too much code.');
$body = json_decode($raw, true);
if (!is_array($body) || !is_string($body['code'] ?? null)) fail(400, 'bad request');
if (strlen($body['code']) > $cfg['max_code']) fail(413, 'That is too much code.');
$tests = $body['tests'] ?? null;
if ($tests !== null && !(is_array($tests) && array_filter($tests, 'is_int') === $tests)) fail(400, 'bad request');
if (!preg_match('/^[A-Z]*[1-9][0-9]*$/', $level)) fail(404, 'not found');

/* at most per_ip checks at once from one address: one lock file per allowed check */
$ip = $_SERVER['REMOTE_ADDR'] ?? '0';
if ($cfg['forwarded_header'] && !empty($_SERVER[$cfg['forwarded_header']])) {
    $parts = explode(',', $_SERVER[$cfg['forwarded_header']]);
    $ip = trim(end($parts));
}
$lock = null;
for ($i = 0; $i < $cfg['per_ip'] && !$lock; $i++) {
    $f = fopen(sys_get_temp_dir() . '/lcg-' . sha1($ip) . "-$i.lock", 'c');
    if ($f && flock($f, LOCK_EX | LOCK_NB)) $lock = $f; else if ($f) fclose($f);
}
if (!$lock) fail(429, 'Too many checks at once from your address: wait a moment.');

@ini_set('zlib.output_compression', '0');
@ini_set('output_buffering', '0');
@set_time_limit(0);
ignore_user_abort(true);          // we notice a closed tab ourselves, and stop Lean on B
header('Content-Type: text/event-stream; charset=utf-8');
header('Cache-Control: no-store');
header('X-Accel-Buffering: no');
while (ob_get_level() > 0) ob_end_flush();
function send(string $s): void { echo $s; flush(); }
/* Some web servers (mod_fcgid: an 8 KB output buffer) hold PHP's output until the buffer fills, so
 * the verdicts would arrive together at the end. A comment line of this many bytes, which the browser
 * ignores, after each batch of events pushes them out at once. 0 switches it off. */
$padding = $cfg['stream_padding'] ?? 9000;
function padding(): string { global $padding; return $padding > 0 ? ':' . str_repeat(' ', $padding) . "\n\n" : ''; }

/* ssh: the key and the known hosts may be given as text in config.php (when the web server's
 * account cannot read any file of yours): they are written to private temporary files. */
function private_file(string $text, string $suffix): string {
    $path = sys_get_temp_dir() . '/lcg-' . sha1($text) . $suffix;
    if (!is_file($path) || file_get_contents($path) !== $text) {
        $tmp = tempnam(sys_get_temp_dir(), 'lcg');
        chmod($tmp, 0600);
        file_put_contents($tmp, $text);
        rename($tmp, $path);
    }
    return $path;
}
$opts = ['-F', '/dev/null', '-T', '-o', 'BatchMode=yes', '-o', 'ConnectTimeout=10',
         '-o', 'ServerAliveInterval=15', '-o', 'StrictHostKeyChecking=yes', '-o', 'IdentitiesOnly=yes'];
if (!empty($cfg['key_text'])) { $opts[] = '-i'; $opts[] = private_file($cfg['key_text'], '.key'); }
if (!empty($cfg['known_hosts_text'])) { $opts[] = '-o'; $opts[] = 'UserKnownHostsFile=' . private_file($cfg['known_hosts_text'], '.hosts'); }
$opts = array_merge($opts, $cfg['ssh_options']);
if (!empty($cfg['jump'])) {      // B is reached through this machine (same key and known hosts)
    $hop = array_merge([$cfg['ssh']], $opts, ['-W', '%h:%p', $cfg['jump']]);
    $opts[] = '-o';
    $opts[] = 'ProxyCommand=' . implode(' ', array_map('escapeshellarg', $hop));
}
$cmd = array_merge([$cfg['ssh']], $opts, [$cfg['remote'], $cfg['remote_command'] . 'level']);
$p = proc_open($cmd, [0 => ['pipe', 'r'], 1 => ['pipe', 'w'], 2 => ['pipe', 'w']], $pipes);
if (!is_resource($p)) {
    send("event: fatal\ndata: " . json_encode(['message' => 'The checking server could not be started.']) . "\n\n");
    exit;
}
$req = json_encode(['level' => ctype_digit($level) ? (int)$level : $level, 'code' => $body['code'], 'tests' => $tests,
                    'stopOnFail' => (bool)($body['stopOnFail'] ?? false)]);
fwrite($pipes[0], strlen($req) . "\n" . $req);   // stdin stays open: closing it tells B to stop
stream_set_blocking($pipes[1], false);
stream_set_blocking($pipes[2], false);
$got = false; $err = ''; $start = time();
while (true) {
    $r = [$pipes[1], $pipes[2]]; $w = null; $x = null;
    $n = stream_select($r, $w, $x, 1);
    foreach ($r as $s) {
        $data = fread($s, 8192);
        if ($data === false || $data === '') continue;
        if ($s === $pipes[1]) { $got = true; send($data . padding()); } else { $err .= $data; }
    }
    if (feof($pipes[1])) break;
    if ($n === 0) { send(": ping\n\n"); }
    if (connection_aborted() || time() - $start > $cfg['max_seconds']) break;
}
$status = proc_get_status($p);
if ($status['running']) proc_terminate($p, 9);   // B sees stdin end and stops Lean
foreach ($pipes as $s) { @fclose($s); }
proc_close($p);
if (!$got && !connection_aborted()) {
    error_log('leancraft: ' . trim($err));
    $why = strpos($err, 'Permission denied') !== false || strpos($err, 'Host key') !== false
        ? 'The checking server refused the connection.' : 'The checking server is not reachable right now.';
    send("event: fatal\ndata: " . json_encode(['message' => $why . ' Try again in a minute.']) . "\n\n");
}
