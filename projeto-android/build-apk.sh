#!/bin/bash
# Compila o APK sem Gradle, usando as ferramentas do Android SDK.
# Uso: ANDROID_SDK=/caminho/do/sdk KS_PASS=senha-da-chave ./build-apk.sh
set -e
SDK=${ANDROID_SDK:?defina ANDROID_SDK}; BT=$SDK/build-tools/35.0.0; AJ=$SDK/platforms/android-35/android.jar
P=$(cd "$(dirname "$0")" && pwd); M=$P/app/src/main; O=$P/build-manual; rm -rf "$O"; mkdir -p "$O"/{res,gen,cls,dex}
sed 's#<manifest xmlns:android="http://schemas.android.com/apk/res/android">#<manifest xmlns:android="http://schemas.android.com/apk/res/android" package="br.app.listacompras" android:versionCode="1" android:versionName="1.0">\n  <uses-sdk android:minSdkVersion="26" android:targetSdkVersion="35"/>#' "$M/AndroidManifest.xml" > "$O/AndroidManifest.xml"
"$BT/aapt2" compile --dir "$M/res" -o "$O/res/res.zip"
"$BT/aapt2" link -o "$O/base.apk" -I "$AJ" --manifest "$O/AndroidManifest.xml" -A "$M/assets" --java "$O/gen" "$O/res/res.zip"
javac -nowarn -source 17 -target 17 -classpath "$AJ" -d "$O/cls" $(find "$M/java" "$O/gen" -name '*.java')
"$BT/d8" --release --min-api 26 --lib "$AJ" --output "$O/dex" $(find "$O/cls" -name '*.class')
cp "$O/base.apk" "$O/unsigned.apk"; (cd "$O/dex" && zip -q -j ../unsigned.apk classes.dex)
"$BT/zipalign" -f -p 4 "$O/unsigned.apk" "$O/aligned.apk"
"$BT/apksigner" sign --ks "$P/lista-compras.keystore" --ks-pass env:KS_PASS --key-pass env:KS_PASS --ks-key-alias lista --out "$P/ListaDeCompras.apk" "$O/aligned.apk"
"$BT/apksigner" verify "$P/ListaDeCompras.apk" && echo "OK: $P/ListaDeCompras.apk"
