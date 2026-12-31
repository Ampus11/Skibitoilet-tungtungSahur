# KOS PUTRA MELATI — Game Horor Kos Multiplayer (Roblox)

Repo ini berisi **rencana pembangunan (plan), dokumen spesifikasi, dan catatan progres** untuk game horor kos Indonesia "KOS PUTRA MELATI" (Roblox, 1–6 pemain) yang dibangun di `C:\Users\rizky\KOSAN3B`.

## Isi Repo

| File / Folder | Keterangan |
|---|---|
| [`PLAN.md`](PLAN.md) | Roadmap 6 tahap pengerjaan (1 tahap per giliran) |
| [`AGENTS.md`](AGENTS.md) | Aturan operasional developer/agent |
| [`docs/architecture.md`](docs/architecture.md) | Standar ukuran & arsitektur bangunan |
| [`docs/workspace-layout.md`](docs/workspace-layout.md) | Struktur folder & daftar ruangan |
| [`docs/visual-atmosphere.md`](docs/visual-atmosphere.md) | Palet visual, furnitur, lighting & audio |
| [`docs/gameplay-integration.md`](docs/gameplay-integration.md) | Interaksi, multiplayer & verifikasi |
| [`docs/story.md`](docs/story.md) | Alur cerita, fase ilusi 2 menit & ending |
| [`MEMORY.md`](MEMORY.md) | Log progres & hasil verifikasi tiap revisi |

## Status Progres

- **Tahap 1–3**: selesai (arsitektur, struktur bangunan, interior & `IllusionProps`).
- **Revisi selesai & tercatat di `MEMORY.md`**: Pos Satpam, Parkiran, Dapur Bersama (real-mesh Creator Store), dan 8 Kamar Mandi (catatan BathRev ada di `MEMORY.md`, namun **hilang dari Place1.rbxl** saat Studio dimuat ulang 31 Des — perlu dibangun ulang).
- **Revisi Dapur Bersama**: selesai di revisi ini (233 part `DapurRev`, 5 lampu `KitchenGlow*`; tersimpan di memori Studio - user perlu Ctrl+S).
- **Revisi Parkiran 2**: selesai - kanopi diperluas ke seluruh 7 bay (258 part `Kanopi`, 4 lampu) dan motor lama diganti 4 kendaraan resmi buatan Roblox (Pickup, Sports Car x2, Van) sebagai pajangan statis (anchored, tanpa seat/script/prompt); 3 bay tersisa untuk motor; `ParkirRev` 534 part; papan "AREA PARKIR KENDARAAN" (tersimpan di memori Studio - user perlu Ctrl+S).
- **Tahap 4-6** (lighting/audio, sistem multiplayer & story, uji akhir): belum dimulai.

## Tooling

- **Rojo 7.8.1** terpasang di mesin build (`%LOCALAPPDATA%\Programs\Rojo\rojo.exe`) beserta plugin Studio (`RojoManagedPlugin.rbxm` di folder Plugins Roblox Studio).
- File place Roblox (`*.rbxl`) dan backup biner tidak di-commit ke repo ini; repo difokuskan untuk plan & dokumentasi.
