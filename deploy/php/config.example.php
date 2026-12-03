<?php
/* Copy this file to config.php (next to run.php) and edit it. Keep the private key and
 * known_hosts OUTSIDE the folder the web server publishes if you can (chmod 600 the key). */
function lcg_config(): array {
    return [
        'ssh'            => 'ssh',                              // the ssh program (full path if it is not on PATH)
        'remote'         => 'lcg@B.example.org',                // the account on server B
        'ssh_options'    => [                                   // the key and B's host key (see DEPLOY.md)
            '-i', '/home/you/leancraft/id_ed25519',
            '-o', 'UserKnownHostsFile=/home/you/leancraft/known_hosts',
        ],
        // Alternatively, when the web server's account cannot read your files (it is often www-data):
        // the key and the known hosts as text. This file is run by PHP, never shown as text; keep it that way
        // (test that PHP runs first) and give the key a forced command on B (DEPLOY.md).
        // 'key_text'         => "-----BEGIN OPENSSH PRIVATE KEY-----\n...\n-----END OPENSSH PRIVATE KEY-----\n",
        // 'known_hosts_text' => "B.example.org ssh-ed25519 AAAA...\n",
        // 'jump'             => 'user@gateway.example.org',   // when B is only reachable through another machine
        'remote_command' => '',   // only when B's key has no forced command: e.g. '/home/lcg/leancraftgame/deploy/leancraft-run '
        'stream_padding' => 9000,     // bytes of padding after each batch of events, if the host buffers output (0: none)
        'per_ip'         => 2,    // checks at once per address
        'max_code'       => 100000,   // characters of code per check
        'max_seconds'    => 900,      // longest a whole check may last
        'forwarded_header' => '',     // behind a proxy: e.g. 'HTTP_X_FORWARDED_FOR'; empty trusts REMOTE_ADDR only
    ];
}
