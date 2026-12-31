#!/bin/bash
set -eu
cd "$(dirname "$0")"
base=$(mktemp -d)
mkdir -p "$base/public_html/proposal/cleo" "$base/cleo-demo-2026"
cp -f ../../public/proposal/cleo/demo.php "$base/public_html/proposal/cleo/"
cd "$base"
echo test >cleo-demo-2026/membership.apk
for age in 0 604800 604801; do
 echo $(($(date +%s)-age)) >cleo-demo-2026/published
 result=$(php -r '$_GET["check"]=1; include "public_html/proposal/cleo/demo.php";')
 body=$(php -r 'register_shutdown_function(function(){echo http_response_code();}); include "public_html/proposal/cleo/demo.php";')
 if [ "$age" = 0 ]; then
   [[ "$result" = *'"available":true'* && "$body" = test ]]
 else
   [[ "$result" = *'"seconds":0,'* && "$body" = *410 ]]
 fi
done
echo "Download and status checks passed"
