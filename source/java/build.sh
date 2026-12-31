#!/bin/bash
# Turns java/ into the smali files in app/smali. Only needed after changing the Java code. Needs a JDK, 11 or later, curl and zip.
set -e; cd "$(dirname "$0")/.."; unset JAVA_TOOL_OPTIONS _JAVA_OPTIONS; T=$(mktemp -d); mkdir $T/c $T/a
TOOLS=$(cd .. && pwd)/tools; . ../tools.sh; android; dx; apktool
javac -nowarn -Xlint:none --release 8 -cp "$TOOLS/android.jar" -d $T/c $(find java java-stubs -name '*.java')
rm -rf $T/c/{android,org} $T/c/ca/tvhome/launcher/{Main,HomeKey}.class
java -cp "$TOOLS/dx.jar" com.android.dx.command.Main --dex --min-sdk-version=23 --output=$T/a/classes.dex $T/c
(cd $T/a && zip -q x.apk classes.dex); java -jar "$TOOLS/apktool.jar" d -q -f -r -o $T/o $T/a/x.apk
rm -f app/smali/ca/tvhome/launcher/{Extra,Cover,Keys,Panel,Screens,Notes,Words,Update}*.smali
cp $T/o/smali/ca/tvhome/launcher/*.smali app/smali/ca/tvhome/launcher/; ls $T/o/smali/ca/tvhome/launcher
find java -name "*.java" | sort | xargs cat | sha256sum > java/built.txt
