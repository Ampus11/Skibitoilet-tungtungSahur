# Identitas Visual, Furnitur, Lighting & Audio

## Palet Warna & Material (Kos Indonesia)
- **Kayu tua:** `Wood` / `WoodPlanks` (cokelat tua)
- **Beton lembap:** `Concrete` (abu-abu kusam)
- **Dinding plaster:** `Plaster` (putih kusam / kuning pudar)
- **Aksen kos lama:** `Brick` / `Concrete` (hijau tua)
- **Kamar mandi:** `SmoothPlastic` / `Cobblestone` (keramik)
- **Lampu:** `Neon` (kuning redup hangat / warm neon)

## Standar Furnitur (`ServerStorage.AssetCatalog`)
- Semua model di `ServerStorage.AssetCatalog` wajib sudah bersih dari script asing, `Anchored = true`, dan memiliki `PrimaryPart` di bagian dasar/bawah.
- Jika model tidak tersedia di katalog, bangun komposisi multi-part proporsional (bukan 1 balok kotak).

## 2 Preset Pencahayaan & Audio
1. **Preset 1 — Mode Ilusi (Menit 00:00 – 02:00):**
   - Lampu terang dan hangat di parkiran, lobby, dapur, dan lorong.
   - `SoundService`: Ambient ramai samar (suara TV di balik kamar, obrolan jauh, suara air/memasak di dapur).
2. **Preset 2 — Mode Horor (Menit 02:00+):**
   - `Lighting.Technology = Future` (atau `ShadowMap` jika perlu optimasi), `ClockTime = 21.5`.
   - Aktifkan `Atmosphere`, `ColorCorrectionEffect`, `BloomEffect`.
   - Lampu lokal redup dengan intensitas berbeda tiap zona (jangan hitam pekat total—pemain harus tetap mengenali ruangan).
   - `SoundService`: Ambient ramai mati mendadak, diganti sunyi mencekam, angin malam, dan trigger suara pintu/bisikan.
