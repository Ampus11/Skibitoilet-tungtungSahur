# PLAN.md — Roadmap Pembangunan KOSAN 3B (From Scratch)

Ikuti tahapan di bawah secara berurutan. Baca dokumen referensi di folder `docs/` sebelum mengeksekusi masing-masing tahap.

## Referensi Spesifikasi
- Standar ukuran & arsitektur: [`docs/architecture.md`](docs/architecture.md)
- Struktur folder & daftar ruangan: [`docs/workspace-layout.md`](docs/workspace-layout.md)
- Palet visual, furnitur, lighting & audio: [`docs/visual-atmosphere.md`](docs/visual-atmosphere.md)
- Interaksi, multiplayer & verifikasi: [`docs/gameplay-integration.md`](docs/gameplay-integration.md)
- Alur cerita, fase ilusi 2 menit & ending: [`docs/story.md`](docs/story.md)

---

## Tahapan Pengerjaan (1 Tahap per Giliran)

### Tahap 1 — Setup Workspace & Core Architecture
- Bersihkan/sesuaikan Baseplate (jadikan dasar tanah/halaman kos).
- Buat seluruh struktur folder resmi di `Workspace` (`KosanExterior`, `Lobby`, `Floor1`, `Floor2`, `Room3B`, `IllusionProps`, `Interactables`, `LightingObjects`, `AINodes`, `SpawnLocations`).
- Buat folder `ServerStorage.AssetCatalog`, `ReplicatedStorage.KosanShared` (`Config`, `RoomCore`), `ServerScriptService.KosanMpServer`, dan `StarterPlayer.StarterPlayerScripts.KosanMpClient` (kerangka awal bersih).
- Catat ke `MEMORY.md`, lalu **BERHENTI**.

### Tahap 2 — Struktur Bangunan Tertutup & AI Nodes
- **Referensi:** `docs/architecture.md` & `docs/workspace-layout.md`
- Bangun fondasi, lantai, dinding luar/dalam, lubang tangga + tangga + railing miring, plafon, atap, kusen pintu, dan jendela untuk 2 lantai termasuk `Room3B` (dengan sekat kamar mandi dalam).
- Pasang `Workspace.AINodes` di koridor F1, tangga, dan koridor F2.

### Tahap 3 — Interior, Furnitur & `IllusionProps`
- **Referensi:** `docs/workspace-layout.md` & `docs/visual-atmosphere.md`
- Isi furnitur ruangan dari `ServerStorage.AssetCatalog` dan buat prop hero unik via **Blender 5.3.1 MCP**.
- Isi `Workspace.IllusionProps` (motor parkiran & dekorasi kos ramai) untuk fase ilusi 2 menit.

### Tahap 4 — Lighting, Atmosfer & Audio
- **Referensi:** `docs/visual-atmosphere.md` & `docs/story.md`
- Siapkan preset **Mode Ilusi** (hangat, terang, ambient ramai) dan **Mode Horor** (redup, `Future`/`ShadowMap`, `Atmosphere`, `ColorCorrectionEffect`, `BloomEffect`, sunyi mencekam).

### Tahap 5 — Sistem Multiplayer, Interaksi, AI BFS & Story
- **Referensi:** `docs/gameplay-integration.md` & `docs/story.md`
- Implementasikan `CollectionService` (`InteractDoor`, `LightSwitch`, `StoryClue`), timer Fase Ilusi 120 detik, penguncian gerbang, AI Hantu BFS, 5 Catatan Harian, dan Bad/True Ending.

### Tahap 6 — Uji & Verifikasi Akhir
- **Referensi:** `docs/gameplay-integration.md`
- Cek error Output, tes alur 2 menit ilusi -> horor -> tangga F1–F2 -> Kamar 3B -> Ending, dan sinkronisasi multiplayer.
