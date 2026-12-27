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
echo [3/4] مزامنة ملفات اللعبة مع Android...
call npx cap sync android
echo [4/4] فتح المشروع في Android Studio لبناء APK/AAB...
call npx cap open android
echo تم! داخل Android Studio اختر: Build ^> Generate Signed Bundle / APK
pause
