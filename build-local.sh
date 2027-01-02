#!/bin/bash
set -e
cd /data/data/com.termux/files/home/cfbuild
export JAVA_HOME=/data/data/com.termux/files/usr/lib/jvm/java-21-openjdk
export PATH=/data/data/com.termux/files/usr/bin:$JAVA_HOME/bin:$PATH
export LD_LIBRARY_PATH=/data/data/com.termux/files/usr/lib:$JAVA_HOME/lib
rm -rf build
mkdir -p build/classes build/dex
echo "[1/6] aapt2 compile res"
aapt2 compile --dir app/src/main/res -o build/res.zip
echo "[2/6] aapt2 link"
sed 's/<manifest xmlns:android="http:\/\/schemas.android.com\/apk\/res\/android">/<manifest xmlns:android="http:\/\/schemas.android.com\/apk\/res\/android" package="com.cfweb.game">/' app/src/main/AndroidManifest.xml > build/AndroidManifest.xml
grep -q 'package="com.cfweb.game"' build/AndroidManifest.xml
aapt2 link -o build/base.apk -I android.jar --manifest build/AndroidManifest.xml -A app/src/main/assets --min-sdk-version 24 --target-sdk-version 34 --version-code 13 --version-name 1.0.12 build/res.zip
echo "[3/6] javac"
"$JAVA_HOME/bin/javac" -source 8 -target 8 -encoding UTF-8 -classpath android.jar -d build/classes app/src/main/java/com/cfweb/game/MainActivity.java
echo "[4/6] d8"
d8 --lib android.jar --min-api 24 --output build/dex $(find build/classes -name '*.class')
echo "[5/6] add classes.dex"
( cd build/dex && "$JAVA_HOME/bin/jar" uf ../base.apk classes.dex )
echo "[6/6] sign"
if [ ! -f cf.keystore ]; then
  "$JAVA_HOME/bin/keytool" -genkeypair -noprompt -keystore cf.keystore -storepass cfgame123456 -keypass cfgame123456 -alias cfgame -keyalg RSA -keysize 2048 -validity 10000 -dname "CN=CF Web Game, OU=DSH, O=DSH, L=Local, ST=Local, C=CN"
fi
apksigner sign --ks cf.keystore --ks-pass pass:cfgame123456 --key-pass pass:cfgame123456 --v1-signing-enabled true --v2-signing-enabled true --v3-signing-enabled true --out CFWebGame.apk build/base.apk
apksigner verify --verbose --print-certs CFWebGame.apk | head -14
ls -lh CFWebGame.apk
echo BUILD_DONE
