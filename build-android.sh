#!/usr/bin/env bash
set -e
echo "============================================"
echo "  Neon Shatter 3D - Android Builder (APK)"
echo "============================================"
command -v node >/dev/null 2>&1 || { echo "[!] Node.js غير مثبت. ثبّته من https://nodejs.org"; exit 1; }
echo "[1/4] تثبيت الحزم..."
npm install
if [ ! -d "android" ]; then
  echo "[2/4] إضافة منصة Android..."
  npx cap add android
fi
echo "[2.5/4] ضبط minSdkVersion = 24 تلقائياً..."
node -e "
const fs = require('fs');
const rules = [
  ['android/variables.gradle', /(minSdkVersion\s*=\s*)(\d+)/g],
  ['android/app/build.gradle', /(minSdk(?:Version)?\s*=?\s*)(\d+)/g],
  ['android/app/src/main/AndroidManifest.xml', /(android:minSdkVersion\s*=\s*[\"'])(\d+)/g]
];
for (const [p, re] of rules) {
  if (!fs.existsSync(p)) continue;
  const orig = fs.readFileSync(p, 'utf8');
  const next = orig.replace(re, (_, pre, v) => pre + Math.max(parseInt(v, 10), 24));
  if (next !== orig) {
    fs.writeFileSync(p, next, 'utf8');
    console.log('Updated minSdkVersion in ' + p);
  }
}
"
echo "[3/4] مزامنة ملفات اللعبة مع Android..."
npx cap sync android
if [ -f "android/gradlew" ]; then
  echo "[4/4] بناء ملف Debug APK مباشرة..."
  (cd android && ./gradlew assembleDebug)
  echo "تم! ملف APK جاهز في: android/app/build/outputs/apk/debug/app-debug.apk"
else
  npx cap open android
fi
