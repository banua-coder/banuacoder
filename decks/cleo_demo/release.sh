#!/bin/bash
set -eu
cd "$(dirname "$0")"
umask 077
if [ ! -f android/app/demo.jks ]; then
  openssl rand -hex 32 > android/app/demo.password
  keytool -genkeypair -alias demo -keystore android/app/demo.jks -storepass:file android/app/demo.password -keyalg RSA -keysize 3072 -validity 3650 -dname 'CN=Banua Coder Demo,O=PT Banua Coder Indonesia,C=ID'
fi
export DEMO_PASSWORD=$(cat android/app/demo.password)
flutter build apk --release
