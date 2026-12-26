# Used by build.sh and source/java/build.sh. Downloads the build tools to tools/ once, and checks each one.
get() { # name, SHA-256, address
  mkdir -p "$TOOLS"; [ -f "$TOOLS/$1" ] || { echo "Downloading $1"; curl -fsSL -o "$TOOLS/$1.part" "$3"; mv "$TOOLS/$1.part" "$TOOLS/$1"; }
  [ "$(sha256sum < "$TOOLS/$1" | cut -d' ' -f1)" = "$2" ] || { echo "$TOOLS/$1 is not the expected file. Delete it and try again."; exit 1; }
}
apktool() { get apktool.jar 56d59c524fc764263ba8d345754d8daf55b1887818b15cd3b594f555d249e2db https://github.com/iBotPeaches/Apktool/releases/download/v2.11.1/apktool_2.11.1.jar; }
signer() { get signer.jar e1299fd6fcf4da527dd53735b56127e8ea922a321128123b9c32d619bba1d835 https://github.com/patrickfav/uber-apk-signer/releases/download/v1.3.0/uber-apk-signer-1.3.0.jar; }
android() { get android.jar 84072541cbb711eff89f7277100ff854929a446dba7ceb1b195c340e0b4fd3cb https://repo1.maven.org/maven2/com/google/android/android/4.1.1.4/android-4.1.1.4.jar; }
dx() { get dx.jar 37581a56fded15ec6f88b46d3c7704cc700a3371f9e75f41b2121e3287769ba9 https://repo1.maven.org/maven2/com/jakewharton/android/repackaged/dalvik-dx/11.0.0_r3/dalvik-dx-11.0.0_r3.jar; }
