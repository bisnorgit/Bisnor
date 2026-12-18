<div align="center">

<img src="branding/banner.webp" alt="صفحه‌های خانه، جست‌وجو و جزئیات فیلم در بیسنور" width="100%">

# بیسنور · Bisnor

**تماشا بدون مرز 💎**

برنامهٔ رایگان و متن‌باز برای پیدا کردن و تماشای فیلم و سریال، با رابط فارسی.

[وب‌سایت بیسنور](https://bisnorgit.github.io/Bisnor/) · [آخرین ریلیس](https://github.com/bisnorgit/Bisnor/releases/latest) · [گزارش مشکل](https://github.com/bisnorgit/Bisnor/issues)

</div>

<div dir="rtl">

## 📦 دانلود بیسنور ۶٫۰٫۰

| پلتفرم | وضعیت و دریافت |
| --- | --- |
| اندروید ۷ به بالا | [دانلود APK عمومی](https://github.com/bisnorgit/Bisnor/releases/download/v6.0.0/Bisnor-Android-6.0.0-universal.apk) |
| ویندوز ۶۴ بیتی | [دانلود نصب‌کننده](https://github.com/bisnorgit/Bisnor/releases/download/v6.0.0/Bisnor-6.0.0-win-x64.exe) |
| لینوکس | [دانلود بستهٔ دسکتاپ](https://github.com/bisnorgit/Bisnor/releases/download/v6.0.0/Bisnor-Linux-6.0.0.tar.gz) |
| وب، از جمله آیفون | [باز کردن نسخهٔ آزمایشی در مرورگر](https://bisnor-pwa.drive-storage-hnn.workers.dev/) |
| تلویزیون سامسونگ، Tizen | [کد نسخهٔ آزمایشی](platforms/tizen/) |

<a href="https://rookieenough.github.io/Orion-Data/app/?id=bisnor"><img src="platforms/web/site/assets/orion-badge.png" alt="دریافت بیسنور از Orion Store" width="160"></a>

فایل‌های مخصوص معماری‌های دیگر اندروید و چک‌سام‌ها در [ریلیس ۶٫۰٫۰](https://github.com/bisnorgit/Bisnor/releases/tag/v6.0.0) هستند. وضعیت سازگاری اندروید تی‌وی در [ایشوی ۱۶](https://github.com/bisnorgit/Bisnor/issues/16) پیگیری می‌شود.

## 🎬 با بیسنور چی کار می‌شه کرد؟

- بین فیلم‌ها و سریال‌ها بگرد، از شیر مرغ تا جون آدمیزاد! با اسم، ژانر یا بازیگر جست‌وجو کن.
- علاقه‌مندی‌ها رو نگه دار و با حساب کاربری بین دستگاه‌ها همگام کن.
- زیرنویس رو تنظیم کن، خودکار برو قسمت بعد یا برای بعد دانلود کن.
- می‌تونی اسم بازیگر و عوامل رو جست‌وجو کنی و صفحهٔ آثارشون رو ببینی. فهرست افراد با باز کردن جزئیات فیلم‌ها کامل‌تر می‌شه. فارسی هم زبان پیش‌فرض نصب تازه‌ست.

## 🔐 امنیت حساب

فعال‌سازی Authenticator از ثبت‌نام یا تنظیمات حساب در دسترس است. پس از فعال‌سازی، کد شش‌رقمی برای ورود لازم است. کدهای یک‌بارمصرف بازیابی را هنگام راه‌اندازی در جای امن نگه دار.

## 🗂️ ساختار ریپو

هر پلتفرم و سرویس، پوشهٔ مخصوص خودش را دارد:

```text
.
├── platforms/
│   ├── android/      # اپ اندروید (Kotlin + Gradle)
│   ├── windows/      # اپ دسکتاپ ویندوز (WPF + WebView2) و بسته‌بندی Inno Setup / WinGet
│   ├── web/
│   │   ├── app/      # رابط وب/PWA (مشترک با ویندوز)
│   │   └── site/     # وب‌سایت معرفی و دانلود (GitHub Pages)
│   └── tizen/        # اپ تلویزیون سامسونگ (Tizen)
├── services/
│   ├── cloudflare/   # Cloudflare Worker (میزبانی PWA و پروکسی API)
│   └── supabase/     # Edge Functions و مایگریشن‌های دیتابیس
├── branding/         # لوگو، بنر و تصاویر برند
├── docs/             # مستندات، راهنمای ساخت و اسکرین‌شات‌ها
└── .github/          # ورک‌فلوهای CI/CD و قالب‌های ایشو
```

## 🤝 ساخت و مشارکت

از [راهنمای ساخت](docs/BUILD.md) شروع کن. اگه باگی پیدا کردی، [یه ایشو باز کن](https://github.com/bisnorgit/Bisnor/issues) و نسخهٔ بیسنور، دستگاه و مراحل دیدن مشکل رو بنویس. اگه ایده یا PR داری، خوشحال می‌شیم ببینیمش!

## 💎 منابع محتوا و مجوز

بیسنور از سرویس‌های **IranFlix** و **نکست مووی** برای دریافت اطلاعات و دسترسی به محتوا استفاده می‌کند. مجوز [MIT](LICENSE) برای کد بیسنور است. داده‌ها، APIها و رسانه‌های سرویس‌های ثالث تابع شرایط صاحبانشان هستند.

اگه بیسنور به کارت اومد، یه ⭐ خوشحالمون می‌کنه.

ساخته‌شده با ❤️ توسط **HNN**

</div>
