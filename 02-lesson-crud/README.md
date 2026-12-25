# 02-lesson-select: NorthwindDb — SELECT asoslari (LIKE gacha)

## Vazifa
`NorthwindDb` database'ida SELECT, WHERE, DISTINCT, ORDER BY, LIMIT, alias,
mantiqiy operatorlar (AND, OR, NOT, IS NULL, IS NOT NULL) va qavslar bilan
ishlashni mustahkamlash. LIKE yoki wildcard ishlatilmaydi.

## Bajarilgan amallar
- `SELECT *` — products jadvalidagi barcha ustun va qatorlar
- `DISTINCT` — customers jadvalidan takrorlanmas country qiymatlari
- Alias — `product_name` → `"ProductName"`, `unit_price` → `"Price"`
- `WHERE` — narx, ombordagi son, NULL qiymatlar bo'yicha filtrlash
- `ORDER BY` — ASC/DESC, bir nechta ustun bo'yicha saralash
- `LIMIT` — eng arzon 5 ta, eng qimmat 8 ta, yuqori 10 ta, 12 ta qator
- Mantiqiy operatorlar — `AND`, `OR`, `NOT`, qavslangan shartlar
- `IS NULL`, `IS NOT NULL` — NULL qiymatlar bilan ishlash

## Topshiriqlar
- **Easy** — 1–10 topshiriqlar (asosiy SELECT amallari)
- **Medium** — 11–15 topshiriqlar (bir nechta shart)
- **Qiyinroq** — 16–20 topshiriqlar (mavzularni birga qo'llash)

## Fayllar
- `homework-01.sql` — barcha topshiriqlar SQL so'rovlari, har biri oldiga
  `-- N-topshiriq` izohi bilan

## Eslatmalar
- Northwind jadval va ustun nomlari kichik harflarda yozilgan.
- LIKE yoki wildcard ishlatilmagan.
- Barcha so'rovlar `NorthwindDb` database'ida bajarilgan.

### Loyihani ishka tushurish
![Tavsif matni](/02-lesson-crud/assets/run_tasks.gif)