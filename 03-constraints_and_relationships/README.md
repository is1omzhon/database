# 03-lesson: CourseHomeworkDb — Constraints va Relationships

## Vazifa
O‘quv markazi uchun talabalar, o‘qituvchilar va kurslar ma’lumotlarini
saqlaydigan `CourseHomeworkDb` database’ini yaratish. PRIMARY KEY, FOREIGN KEY,
UNIQUE, CHECK constraint’lar va 1:1, 1:N, M:N relationship’larni amaliyotda
qo‘llash.

## Bajarilgan amallar

### Easy — asosiy jadvallar va constraint’lar
- `CREATE DATABASE "CourseHomeworkDb"` — postgres bazasida alohida
- `"Teachers"` — `"TeacherId"` (IDENTITY, PK ustun yonida), `"FirstName"`, `"LastName"` (NOT NULL)
- `"Students"` — `"StudentId"` (IDENTITY), `"FirstName"`, `"LastName"`, `"Email"`,
  `"IsActive"` (NOT NULL DEFAULT true), PK jadval darajasida nom bilan (`"PK_Students"`)
- `"Courses"` — `"CourseId"` (IDENTITY, PK), `"Title"` (NOT NULL), `"Price"` (NOT NULL, NUMERIC),
  `"TeacherId"` (NULL ga ruxsat)
- `"UQ_Students_Email"` — `"Students"."Email"` ga nomlangan UNIQUE
- `"CK_Courses_Price"` — `"Courses"."Price"` manfiy bo‘lmasligi uchun CHECK
- `"FK_Courses_Teachers"` — `ALTER TABLE` orqali, `ON DELETE SET NULL`
- `"StudentProfiles"` — `"StudentId"` ham PK, ham FK (`ON DELETE CASCADE`), 1:1 munosabat
- `"Enrollments"` — composite PK (`"StudentId"`, `"CourseId"`), `"EnrolledAt"` DEFAULT CURRENT_DATE
- `"Enrollments"` FK’lari — `"Students"` va `"Courses"` ga, `ON DELETE CASCADE` (M:N)

### Medium — ma’lumot kiritish va qoidalarni tekshirish
- 2 ta o‘qituvchi, 3 ta talaba, 2 ta kurs `INSERT`
- Bitta talaba `"IsActive"` ko‘rsatilmasdan qo‘shilgan — DEFAULT `true` ishlagan
- Kamida bitta kurs o‘qituvchiga bog‘langan (`"TeacherId"`)
- Bitta talaba profili yaratilgan; talabalar kurslarga yozilgan (`"Enrollments"`)
- Har bir jadval `SELECT *` bilan ko‘rilgan
- `"PracticeKeys"` jadvali — PK’siz yaratilib, `ALTER TABLE` bilan nomlangan PK qo‘shilgan
- `"PracticeKeys"` ga CHECK constraint qo‘shilib, keyin nomi bilan `DROP CONSTRAINT` qilingan

### Qiyinroq — relationship va xatoliklarni sinash
- UNIQUE xatosi — mavjud email bilan ikkinchi talaba qo‘shishga urinish
- CHECK xatosi — manfiy `"Price"` bilan kurs qo‘shishga urinish
- FOREIGN KEY xatosi — mavjud bo‘lmagan `"StudentId"` bilan yozilish qo‘shish
- Composite PK xatosi — mavjud juftlikni qayta qo‘shish
- 1:1 cheklovi — profili bor talabaga ikkinchi profil qo‘shish
- `BEGIN` / `ROLLBACK` bilan `ON DELETE CASCADE` va `ON DELETE SET NULL` sinovlari

## Topshiriqlar
- **Easy** — 1–10 topshiriqlar (jadvallar, PK, FK, UNIQUE, CHECK)
- **Medium** — 11–15 topshiriqlar (INSERT, DEFAULT, PracticeKeys, DROP CONSTRAINT)
- **Qiyinroq** — 16–20 topshiriqlar (xatolik sinovlari, transaction, CASCADE/SET NULL)

## Fayllar
- `homework.sql` — barcha topshiriqlar SQL buyruqlari, `-- N-topshiriq` izohlari bilan

## Eslatmalar
- Database, jadval va ustun nomlari PascalCase va ikki qo‘shtirnoq ichida.
- `CREATE DATABASE` postgres bazasida alohida bajarilgan (transaction ichida emas).
- 16–18-topshiriqlardagi xatolik sinovlari ataylab xato beradi — SQL izohida saqlangan,
  har biri alohida bajarilgan.
- 19–20-topshiriqlarda `BEGIN` / `ROLLBACK` ishlatilgan, ma’lumotlar tiklangan.
- Mavjud `NorthwindDb`, `SchoolRelationshipsDb` va boshqa bazalarga tegilmagan.

