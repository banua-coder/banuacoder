<?php
// The private publication record survives site builds and APK reinstalls.
header('Cache-Control: private, no-store, max-age=0');
header('X-Robots-Tag: noindex, nofollow');
header('X-Content-Type-Options: nosniff');
$dir = dirname(__DIR__, 3) . '/cleo-demo-2026/';
$apk = $dir . 'membership.apk';
$start = (int) @file_get_contents($dir . 'published');
$now = time();
$end = $start + 7 * 86400;
$left = $start > 0 && $now >= $start ? max(0, $end - $now) : 0;
if (isset($_GET['check'])) {
    header('Content-Type: application/json');
    echo json_encode(['seconds' => $left, 'expires' => $end, 'available' => $left > 0 && is_readable($apk)]);
    exit;
}
if (!$left || !is_readable($apk)) {
    http_response_code(410);
    header('Content-Type: text/html; charset=utf-8');
    echo '<meta name="viewport" content="width=device-width"><p>Unduhan demo telah ditutup. <a href="tel:+6287784808269">Hubungi Ryan di Banua Coder</a> atau <a href="./">lihat proposal</a>.</p>';
    exit;
}
header('Content-Type: application/vnd.android.package-archive');
header('Content-Disposition: attachment; filename="Cleo-Membership-Demo.apk"');
header('Content-Length: ' . filesize($apk));
readfile($apk);
