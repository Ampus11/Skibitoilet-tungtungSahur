# Struktur Folder & Daftar Ruangan di Workspace

Semua objek 3D wajib dikelompokkan rapi ke dalam folder berikut:

- **`Workspace.KosanExterior`**
  - Gerbang besi (dapat dikunci otomatis saat fase horor), dinding pagar pembatas, halaman depan, jalan kecil, area parkir motor, lampu jalan, vegetasi sederhana.
- **`Workspace.Lobby`**
  - Meja resepsionis/administrasi (lokasi **Buku Daftar Penghuni** untuk True Ending), kursi/sofa tunggu, rak sepatu, **Papan Aturan Kos**, papan nama **"KOSAN 3B"**, tanaman pot, tempat sampah.
- **`Workspace.Floor1`**
  - Koridor utama, kamar-kamar penghuni, **dapur bersama** (kompor, wastafel, meja, rak — lokasi Catatan Hari 1), kamar mandi umum (toilet, shower, wastafel, partisi), gudang (lokasi Catatan Hari 2), dan tangga ke Lantai 2.
- **`Workspace.Floor2`**
  - Dinding luar lengkap, koridor lantai 2, kamar-kamar penghuni (lokasi Catatan Hari 4), balkon dengan railing pengaman (lokasi Catatan Hari 3), area jemuran.
- **`Workspace.Room3B`**
  - Kamar khusus "Raka" dengan **kamar mandi dalam** (sekat + pintu + toilet/shower).
  - Berisi: kasur lama, lemari, meja belajar, **Catatan Hari 5** (`ProximityPrompt`), KTM/HP retak milik Raka, dan detail mencurigakan.
- **`Workspace.IllusionProps`**
  - Objek yang HANYA muncul saat fase ilusi 2 menit pertama: 3–4 motor di parkiran, dekorasi kos aktif/rapi, dan sumber audio ramai.
- **`Workspace.Interactables`**
  - Semua pintu interaktif (`ProximityPrompt`), saklar lampu, item kunci/puzzle, dan catatan harian.
- **`Workspace.LightingObjects`**
  - Semua fixture lampu fisik beserta `PointLight`/`SpotLight`.
- **`Workspace.AINodes`**
  - Part transparan (`CanCollide = false`, `Transparency = 1`) sebagai waypoint navigasi AI Hantu BFS di Lantai 1, tangga, dan Lantai 2.
- **`Workspace.SpawnLocations`**
  - `LobbySpawn` wajib berada di dalam area halaman/Lobby.
