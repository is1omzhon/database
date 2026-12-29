# 02-lesson: NorthwindDb — LIKE va undan keyingi mavzular

## Vazifa
`NorthwindDb` database'ida LIKE, IN, BETWEEN, agregat funksiyalar (SUM, AVG,
COUNT, MIN, MAX), NOT IN, NOT BETWEEN, NOT LIKE, ILIKE, sana oralig'i,
ANY/ALL, EXISTS/NOT EXISTS, LIMIT/OFFSET mavzularini mustahkamlash.

Bu darsda ikkita uyga vazifa bor:
- `homework-01.sql` — LIKE gacha bo'lgan mavzular (SELECT, WHERE, ORDER BY, LIMIT)
- `homework-02.sql` — LIKE va undan keyingi mavzular (agregatlar, EXISTS va h.k.)

## Bajarilgan amallar (homework-02.sql)
- `LIKE` va `%` — Ch bilan boshlanadigan, s bilan tugaydigan, ichida "on" bor nomlar
- `LIKE` va `_` — Ch bilan boshlanib, 5 ta belgidan iborat nomlar
- `IN` — Germany, France, Brazil davlatlari
- `BETWEEN` — narx 10 dan 30 gacha (ikkala chegara kiradi)
- Agregatlar — `SUM`, `AVG`, `COUNT(*)`, `MIN`, `MAX`
- `NOT IN`, `NOT BETWEEN`, `NOT LIKE` — inkor shartlar
- `ILIKE` — harf kattaligidan qat'i nazar "chai" qidirish
- Sana oralig'i — 1997-yil buyurtmalari
- `> ANY`, `> ALL` — ichki so'rov bilan taqqoslash
- `EXISTS`, `NOT EXISTS` — buyurtmasi bor/yo'q mijozlar
- `LIMIT` va `OFFSET` — dastlabki 5 tani o'tkazib, keyingi 10 tasi

## Topshiriqlar
- **Easy** — 1–10 topshiriqlar (operatorlar va agregatlar)
- **Medium** — 11–15 topshiriqlar (inkor, katta-kichik harf, sana)
- **Qiyinroq** — 16–20 topshiriqlar (so'rovlarni birlashtirib ishlatish)

## Fayllar
- `homework-01.sql` — LIKE gacha bo'lgan topshiriqlar
- `homework-02.sql` — LIKE va undan keyingi topshiriqlar
- `README.md` — ushbu tavsif

## Eslatmalar
- Northwind jadval va ustun nomlari kichik harflarda yozilgan.
- Barcha so'rovlar `NorthwindDb` database'ida bajarilgan.
- `homework-02.sql` da har bir topshiriq oldiga `-- N-topshiriq` izohi qo'yilgan.

### Loyihani ishka tushurish
![Tavsif matni](assets/run_homework_2.gif)
