# دليل رفع اللعبة على GitHub ونشرها على Google Play Store

## أولًا: الرفع على GitHub وتشغيل GitHub Pages
1. أنشئ مستودعًا جديدًا على GitHub (مثل `neon-shatter-3d`).
2. ارفع جميع ملفات هذا المجلد إلى فرع `main` (عبر المتصفح أو أوامر Git):
   ```bash
   git init
   git add .
   git commit -m "Initial release: Neon Shatter 3D"
   git branch -M main
   git remote add origin https://github.com/USERNAME/neon-shatter-3d.git
   git push -u origin main
   ```
3. من إعدادات المستودع (**Settings > Pages**)، اختر **Source: GitHub Actions**. سيتم نشر اللعبة تلقائيًا عبر ملف `.github/workflows/pages.yml`.

## ثانيًا: تحويل اللعبة إلى تطبيق Android (.aab) لمتجر Google Play
1. ثبّت [Node.js](https://nodejs.org/) و[Android Studio](https://developer.android.com/studio).
2. داخل مجلد المشروع نفّذ:
   ```bash
   npm install
   npx cap add android
   npx cap sync android
   npx cap open android
   ```
3. من داخل Android Studio:
   - أضف أيقونة اللعبة (`mipmap`) وتأكد من `applicationId`: `com.neonstudio.neonshatter`.
   - اختر **Build > Generate Signed Bundle / APK > Android App Bundle (.aab)**.
   - احتفظ بملف التوقيع (`keystore`) في مكان آمن.

## ثالثًا: تفعيل الشراء الحقيقي للزمرد عبر Google Play Billing
الكود داخل `index.html` يتضمن نقطة ربط جاهزة:
```js
window.AndroidBilling.purchase(pendingPack.sku);
```
- في **Google Play Console > Monetize > In-app products** أنشئ المنتجات الاستهلاكية التالية:
  - `emeralds_500` — السعر: `$5.00` (500 زمرد)
  - `emeralds_1000` — السعر: `$10.00` (1,000 زمرد)
  - `emeralds_2500` — السعر: `$20.00` (2,500 زمرد)
- اربط جسر `JavascriptInterface` باسم `AndroidBilling` مع مكتبة **Google Play Billing Library** (أو إضافة `cordova-plugin-purchase` / `revenuecat`) لإضافة الزمرد بعد تأكيد الدفع من السيرفر.
- بعد اختبار التطبيق، ارفع ملف `.aab` إلى **Production** أو **Internal Testing** في Google Play Console.
