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
echo "[3/4] مزامنة ملفات اللعبة مع Android..."
npx cap sync android
if [ -f "android/gradlew" ]; then
  echo "[4/4] بناء ملف Debug APK مباشرة..."
  (cd android && ./gradlew assembleDebug)
  echo "تم! ملف APK جاهز في: android/app/build/outputs/apk/debug/app-debug.apk"
else
  npx cap open android
fi
