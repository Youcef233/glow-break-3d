# هيكل مشروع تحطيم النيون 3D (NEON SHATTER)

```text
neon-shatter-3d/
├── index.html                        # اللعبة الكاملة (لـ GitHub Pages)
├── manifest.json                     # إعدادات PWA والتثبيت
├── sw.js                             # Service Worker للعمل السريع والكاش
├── privacy-policy.html               # سياسة الخصوصية (متطلب Google Play)
├── package.json                      # حزم Capacitor لبناء Android
├── capacitor.config.json             # إعدادات تطبيق Android (com.neonstudio.neonshatter)
├── README.md                         # نظرة عامة على المشروع
├── PLAY_STORE_GUIDE_AR.md            # خطوات الرفع على GitHub وبناء .aab
├── STORE_LISTING_AR.md               # نصوص وصف التطبيق لمتجر Google Play
├── PROJECT_STRUCTURE.md              # هذا الملف
├── icons/
│   ├── icon-192.png                  # أيقونة التطبيق 192×192
│   └── icon-512.png                  # أيقونة التطبيق 512×512
├── www/                              # مجلد الويب الذي يستخدمه Capacitor
│   ├── index.html
│   ├── manifest.json
│   ├── sw.js
│   └── icons/
│       ├── icon-192.png
│       └── icon-512.png
├── android-billing/
│   └── BillingBridge.kt              # جسر Google Play Billing لشراء الزمرد
└── .github/
    └── workflows/
        ├── pages.yml                 # نشر تلقائي لـ GitHub Pages
        └── build-android.yml         # بناء ملف app-debug.apk تلقائيًا
```

## المراحل الـ 10 المكتملة
| المرحلة | الاسم | النوع | الطول | المكافأة |
|---|---|---|---|---|
| 1 | بوابة المبتدئين | تعليمية | 150 م | 60 كرة |
| 2 | نفق البلورات | تعليمية | 180 م | 80 كرة |
| 3 | صحوة الأفخاخ | متوسطة | 210 م | 110 كرة |
| 4 | ممر الصعق | متوسطة | 235 م | 135 كرة |
| 5 | اختبار الحراس | متوسطة | 260 م | 165 كرة |
| 6 | عاصفة النيون | صعبة ⚠️ | 285 م | 220 كرة |
| 7 | مصيدة الأشواك | صعبة ⚠️ | 305 م | 260 كرة |
| 8 | رقصة الحواجز | صعبة ⚠️ | 325 م | 310 كرة |
| 9 | هاوية الصاعقة | صعبة ⚠️ | 345 م | 370 كرة |
| 10 | عرش البطولة النهائي | صعبة 👑 | 380 م | 500 كرة + جائزة كبرى (+1,000 كرة وكرة التاج) |
