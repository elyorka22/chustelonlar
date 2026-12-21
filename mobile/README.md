# Chust E'lon — Flutter ilovalar

Sayt [elyorka22/chustelonlar](https://github.com/elyorka22/chustelonlar) asosida ikkita Flutter ilova:

1. **user_app** — foydalanuvchi ilovasi (`Chust E'lon`)
2. **admin_app** — admin/moderator paneli (`Chust E'lon Admin`)

Ikkalasi ham `backend` REST API orqali ishlaydi.

Bu Mac'da Flutter ishga tushirish shart emas. APK GitHub Actions'da yig'iladi.

## APK ni GitHub Actions orqali yig'ish

1. Loyihani GitHub'ga yuklang (`main` yoki `master` branch).
2. Repo → **Actions** → **Build APK**.
3. **Run workflow** bosing.
4. Ixtiyoriy: `api_base_url` kiriting, masalan `http://192.168.1.10:4000`.
5. Tugagach artifactlardan APK yuklab oling:
   - `chust-elon-user`
   - `chust-elon-admin`

Har bir push va pull request'da ham APK yig'iladi.

Repo Settings → Secrets and variables → Actions → Variables → `API_BASE_URL` qo'yish mumkin. Workflow shu qiymatni ishlatadi.

## Test APK ni telefonda ochish

API URL ko'rsatilmasa, ilova **demo rejimda** ishlaydi. Namuna e'lonlar, chegirmalar va admin panel ochiladi. Dizaynni ko'rish uchun backend shart emas.

Haqiqiy API ulash uchun:

1. Kompyuterda API ni ishga tushiring: `cd mobile/backend && npm install && npm start`
2. Telefon va kompyuter bitta Wi-Fi da bo'lsin
3. Ilovada **API URL** maydoniga `http://KOMPYUTER_IP:4000` yozing
4. Keyin login qiling

Yoki workflow ishga tushganda `api_base_url` ni oldindan bering.

Test akkauntlar:

| Rol | Email | Parol |
|-----|-------|-------|
| Admin | admin@chustelon.uz | admin123456 |
| User | user@chustelon.uz | user123456 |
| Business | business@chustelon.uz | user123456 |

## iOS

iOS build uchun macOS runner va Apple sertifikat kerak. Hozir CI faqat Android APK yig'adi. Keyin `flutter build ipa` qo'shish mumkin.

Paket nomlari:

- User: `uz.chustelon.chust_elon`
- Admin: `uz.chustelon.chust_elon_admin`

## Eslatma

Flutter ilovalar asl Next.js saytining server action'lariga ulanmaydi. Ular `backend` dagi REST API bilan ishlaydi.
