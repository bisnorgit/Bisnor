# 🛠️ راهنمای Build بیسنور

این سند مراحل Build و آماده‌سازی نسخه‌های Android، Windows Desktop، Web/PWA و Tizen را توضیح می‌دهد.

## 🗂️ ساختار پوشه‌ها

| مسیر | توضیح |
| --- | --- |
| `platforms/android/` | پروژهٔ اندروید (Gradle + Kotlin) |
| `platforms/windows/` | اپ دسکتاپ ویندوز (WPF + WebView2)، تست‌ها و بسته‌بندی Inno Setup / WinGet |
| `platforms/web/app/` | فایل‌های رابط وب و PWA (مشترک با WebView2 ویندوز) |
| `platforms/web/site/` | وب‌سایت معرفی و دانلود (GitHub Pages) |
| `platforms/tizen/` | اپ تلویزیون سامسونگ (Tizen) |
| `services/cloudflare/worker/` | Cloudflare Worker (میزبانی PWA و پروکسی API) |
| `services/supabase/` | Edge Functions و مایگریشن‌های Supabase |
| `branding/` | لوگو، بنر و تصاویر برند |

```bash
git clone https://github.com/bisnorgit/Bisnor.git
cd Bisnor
```

## 🤖 Android

نیازمندی‌ها: Android Studio، JDK 17، Android SDK 35 و Git.

```bash
cd platforms/android
```

فایل `local.properties.example` را به `local.properties` کپی و مسیر SDK و تنظیمات Supabase را وارد کنید.

Build Debug:

```bash
./gradlew assembleDebug
```

روی Windows:

```cmd
gradlew.bat assembleDebug
```

Build Release:

```bash
./gradlew assembleRelease
```

خروجی‌ها در `platforms/android/app/build/outputs/apk/` قرار می‌گیرند. برای امضای Release فایل `keystore.properties.example` را به `keystore.properties` کپی کنید.

## 🖥️ Windows Desktop — Experimental

مسیر پروژه:

```text
platforms/windows/BisnorDesktop/
```

نیازمندی‌ها: Windows 10/11 x64، .NET 10 SDK، WebView2 Runtime و Inno Setup 6+.

Development:

```powershell
cd platforms/windows/BisnorDesktop
dotnet restore
dotnet run
```

پیش از Build، کلاینت API-only مشترک Windows و PWA را بررسی کنید. این اسکریپت هر snapshot آفلاین قدیمی را نیز حذف می‌کند:

```powershell
.\platforms\windows\sync-live-web-assets.ps1
```

Build:

```powershell
dotnet build platforms/windows/BisnorDesktop/BisnorDesktop.csproj -c Release
```

Publish:

```powershell
dotnet publish platforms/windows/BisnorDesktop/BisnorDesktop.csproj `
  -c Release `
  -r win-x64 `
  --self-contained false `
  -p:PublishSingleFile=false `
  -o platforms/windows/publish
```

تست‌های JavaScript کلاینت:

```powershell
node platforms/windows/tests/catalog-pagination.test.js
node platforms/windows/tests/two-source-merge.test.js
```

ساخت Installer:

```powershell
& "C:\Users\<User>\AppData\Local\Programs\Inno Setup 6\ISCC.exe" /DMyAppVersion="6.0.0" platforms/windows/packaging/innosetup/Bisnor.iss
```

خروجی در `platforms/windows/packaging/innosetup/Output/` ساخته می‌شود.

WinGet manifest:

```text
platforms/windows/packaging/winget/manifests/h/HNN/Bisnor/5.2.0/
```

اعتبارسنجی:

```powershell
winget validate --manifest platforms/windows/packaging/winget/manifests/h/HNN/Bisnor/5.2.0
```

تست Local Manifest:

```powershell
winget settings --enable LocalManifestFiles
winget install --manifest platforms/windows/packaging/winget/manifests/h/HNN/Bisnor/5.2.0
```

## 🌐 Web / PWA و Cloudflare Worker

فایل‌های رابط وب در `platforms/web/app/` هستند و همان‌ها در WebView2 ویندوز هم استفاده می‌شوند.

```powershell
cd services/cloudflare/worker
npm install
npx wrangler secret put IRANFLIX_API_KEY   # فقط یک‌بار، هرگز commit نشود
npm run check
npm run deploy
```

وب‌سایت معرفی در `platforms/web/site/` است و ورک‌فلوی Pages آن را روی GitHub Pages منتشر می‌کند.

## 📺 Tizen TV

مسیر پروژه: `platforms/tizen/`. تست پروکسی کاتالوگ:

```powershell
node platforms/tizen/tests/local-catalog-proxy.test.js
```

## 🗄️ Supabase

مایگریشن‌ها در `services/supabase/migrations/` و Edge Functions در `services/supabase/functions/` قرار دارند:

```powershell
supabase --workdir services/supabase db push
supabase --workdir services/supabase functions deploy recover-account
supabase --workdir services/supabase functions deploy telegram-release-bot
```

## 🧪 تست

```bash
cd platforms/android
./gradlew test
./gradlew connectedAndroidTest
```

```powershell
node platforms/windows/tests/catalog-pagination.test.js
node platforms/windows/tests/two-source-merge.test.js
node platforms/tizen/tests/local-catalog-proxy.test.js
```

هیچ Service Role Key، Database Password، signing key، keystore، PFX یا certificate خصوصی را commit نکنید.

برای خطاهای رایج به [TROUBLESHOOTING.md](TROUBLESHOOTING.md) مراجعه کنید.
