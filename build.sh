#!/bin/bash
# Usage: build.sh <versionCode> <versionName>. Builds source/app, signs it and writes HomyTV-<versionName>.apk. Needs a JDK, 11 or later, and curl.
# The key is signing/tvhome.p12, with its password in signing/password.txt. Without one, a new key is made. Keep it: Android only installs updates signed with the same key.
set -e; [ $# = 2 ] || { sed -n 2p "$0"; exit 1; }; cd "$(dirname "$0")"; unset JAVA_TOOL_OPTIONS _JAVA_OPTIONS
TOOLS=$PWD/tools; . ./tools.sh; apktool; signer
[ "$(cd source; find java -name "*.java" | sort | xargs cat | sha256sum)" = "$(cat source/java/built.txt)" ] || { echo "The Java code changed. Run source/java/build.sh first."; exit 1; }
if [ ! -f signing/tvhome.p12 ]; then
  echo "Making a new signing key in signing/"; mkdir -p signing; od -An -N16 -tx1 /dev/urandom | tr -d ' \n' > signing/password.txt; P=$(cat signing/password.txt)
  keytool -genkeypair -keystore signing/tvhome.p12 -storetype PKCS12 -alias tvhome -dname "CN=Homy TV" -keyalg RSA -keysize 2048 -validity 10000 -storepass "$P" -keypass "$P"
fi
sed -i "s/versionCode: .*/versionCode: $1/;s/versionName: .*/versionName: $2/" source/app/apktool.yml
sed -i "s/^const VERSION='[^']*',BUILT='[^']*'/const VERSION='$2',BUILT='$(date +%F)'/" source/app/assets/home.html; grep -q "^const VERSION='$2'" source/app/assets/home.html
T=$(mktemp -d); java -jar "$TOOLS/apktool.jar" b source/app -o "$T/u.apk" >/dev/null
P=$(cat signing/password.txt); java -jar "$TOOLS/signer.jar" -a "$T/u.apk" --ks signing/tvhome.p12 --ksAlias tvhome --ksPass "$P" --ksKeyPass "$P" -o "$T/o" | grep -iE 'verified|SHA256|errors'
rm -rf source/app/build source/app/dist; cp "$T"/o/*.apk "HomyTV-$2.apk"; ls -l "HomyTV-$2.apk"
