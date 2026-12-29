@echo off
chcp 65001 >nul
echo ============================================
echo   Neon Shatter 3D - Android Builder (APK)
echo ============================================
where node >nul 2>nul
if %errorlevel% neq 0 (
  echo [!] Node.js غير مثبت. ثبّته أولًا من https://nodejs.org
  pause
  exit /b 1
)
echo [1/4] تثبيت الحزم...
call npm install
if not exist android (
  echo [2/4] إضافة منصة Android...
  call npx cap add android
)
echo [2.5/4] ضبط minSdkVersion = 24 تلقائياً...
node -e "const fs=require('fs');const rules=[['android/variables.gradle',/(minSdkVersion\s*=\s*)(\d+)/g],['android/app/build.gradle',/(minSdk(?:Version)?\s*=?\s*)(\d+)/g],['android/app/src/main/AndroidManifest.xml',/(android:minSdkVersion\s*=\s*['\x22])(\d+)/g]];for(const[p,re]of rules){if(!fs.existsSync(p))continue;const o=fs.readFileSync(p,'utf8');const n=o.replace(re,(_,pre,v)=>pre+Math.max(parseInt(v,10),24));if(n!==o){fs.writeFileSync(p,n,'utf8');console.log('Updated minSdkVersion in '+p);}}"
echo [3/4] مزامنة ملفات اللعبة مع Android...
call npx cap sync android
echo [4/4] فتح المشروع في Android Studio لبناء APK/AAB...
call npx cap open android
echo تم! داخل Android Studio اختر: Build ^> Generate Signed Bundle / APK
pause
