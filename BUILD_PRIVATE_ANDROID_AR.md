# بناء تطبيق Android مع إبقاء مستودع GitHub خاصًا (Private)

يمكنك إبقاء الكود **خاصًا تمامًا (Private)** وبناء ملف التطبيق دون نشر الكود للعامة بطريقتين:

## الطريقة 1: البناء السحابي المجاني عبر GitHub Actions (بدون برامج على جهازك)
1. داخل مستودعك الخاص `Youcef233/neon-shatter-3d` تأكد من وجود:
   - مجلد `www/` (وبداخله `index.html`, `manifest.json`, `sw.js`, `icons/`)
   - ملف `.github/workflows/build-android.yml`
   - ملفي `package.json` و`capacitor.config.json` في الجذر
2. افتح تبويب **Actions** ← اختر **Build Android App (APK)** ← اضغط **Run workflow**.
3. بعد انتهاء البناء، ستجد ملف **`neon-shatter-3d-apk`** جاهزًا للتحميل وتثبيته مباشرة على هاتفك Android!

## الطريقة 2: البناء بنقرة واحدة على جهازك (لإخراج نسخة `.aab` لـ Google Play)
- **Windows:** شغّل الملف `build-android.bat`.
- **macOS / Linux:** شغّل الملف `build-android.sh`.
- داخل **Android Studio** اختر **Build → Generate Signed Bundle / APK → Android App Bundle (.aab)** ثم ارفعه إلى **Google Play Console**.
- لإفعيل شراء الزمرد الحقيقي (`emeralds_1000` بـ `$10.00`)، انسخ ملف `android-billing/BillingBridge.kt` إلى مجلد `MainActivity.kt` داخل `android/app/src/main/java/com/neonstudio/neonshatter/`.
