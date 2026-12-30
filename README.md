# Yodla English

Inglizcha–o'zbekcha so'z yodlash ilovasi. Butun ilova bitta `index.html` faylida.

Manzil: https://huzayfahjr.github.io/Yodla/

## Imkoniyatlar

- **Bugungi reja** — takrorlash vaqti kelgan va yangi so'zlar; oraliqlar 1, 3, 7, 16, 35 kun.
- **7 xil mashq** — test, kartochka, eshitish, yozish, harf yig'ish, juftlash, gap to'ldirish.
- **Mavzular** — o'zingiz yaratasiz yoki 10 ta tayyor mavzudan (120 ta so'z) olasiz, har birini alohida yodlaysiz.
- **Essential 1 va 2** — 4000 Essential English Words 1- va 2-kitoblaridagi 30 tadan unit, 600 tadan so'z; har bir unitning foizi ko'rinadi. Tarjima va misollar o'zimizniki.
- **Talaffuz** — eng ko'p ishlatiladigan so'zlar uchun tayyor britancha ovoz yozuvlari; karnayni ikkinchi marta bossangiz, sekin o'qiydi. Boshqa so'zlarni qurilma ovozi o'qiydi.
- **Misollar** — har bir so'zga o'zingiz yoki AI yordamida misol gap qo'shasiz.
- **AI (ixtiyoriy)** — tarjima, misollar, mavzuga so'z tanlash, rasmdan so'z ajratish. Server: [Istizkor/worker](https://github.com/Huzayfahjr/Istizkor/tree/main/worker).

## Telefonga o'rnatish

Saytni Chrome'da oching va «O'rnatish» tugmasini bosing (yoki ⋮ → «Ilovani o'rnatish»). Ilova internetsiz ham ochiladi; ovoz fayllari birinchi eshitilganda saqlanadi.

So'zlar faqat shu qurilmada (`localStorage`) saqlanadi. Ko'chirish uchun: Sozlamalar → Zaxira nusxa.

## Fayllar

| Fayl | Vazifasi |
|---|---|
| `index.html` | Butun ilova. Shu fayl claude.ai artifakti sifatida ham ishlaydi |
| `voice/` | Ovoz yozuvlari: har bir `N.mp3` da bir nechta so'z, `index.json` da ularning o'rni |
| `sw.js` | Internetsiz ishlash. Fayllar ro'yxati o'zgarsa `VERSION`, ovozlar qayta yig'ilsa `VOICE` ni oshiring |
| `version.json` | Oxirgi versiya raqami va `index.html` hajmi. Ilova shunga qarab yangilanadi |
| `manifest.webmanifest`, `icons/` | Telefonga o'rnatish uchun |

Ovozlar [Kokoro-82M](https://huggingface.co/hexgrad/Kokoro-82M) (Apache 2.0) modeli bilan tayyorlangan.

## Yangi versiya chiqarish

1. `index.html` da `APPV` raqamini oshiring va `NEWS` ro'yxatiga nima o'zgarganini yozing.
2. `./release.sh` ni ishga tushiring: u `version.json` ni shu raqam va hajm bilan yangilaydi.
