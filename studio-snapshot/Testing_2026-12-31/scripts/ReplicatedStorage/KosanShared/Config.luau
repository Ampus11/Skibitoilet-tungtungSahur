--!strict
--[[
	KosanShared/Config (ModuleScript)
	Pusat konfigurasi & data KOSAN 3B.
	Tahap 1: kerangka awal.
	Revisi NPC: database dialog 9 NPC (penghuni Kamar 1A/1B/1C/2A/2B/2C/3A/3B + Satpam).

	Struktur data NPC:
		NPCs[NamaModelNPC] = {
			Name = "Nama panggilan",
			Role = "Peran / kamar",
			Accent = Color3,
			StartVariants = { "nodeId1", "nodeId2" },  -- dirotasi tiap kali mengobrol
			Nodes = {
				[nodeId] = {
					Text = { "halaman 1", "halaman 2", ... },
					Emote = "nod" | "wave" | "think" | "shake" (opsional),
					Choices = { { label = "...", next = "nodeId lain" }, ... }  -- next nil = tutup dialog
				},
			},
		}
]]

local Config = {
	Game = {
		MaxPlayers = 6,
		IllusionPhaseSeconds = 120,
	},
	Dialogue = {
		CharsPerSecond = 40,
		MaxDistance = 22,
		PromptDistance = 9,
		GreetCooldown = 10,
	},
	Clues = {},    -- 5 Catatan Harian Raka (Tahap 5)
	Lighting = {}, -- Preset Mode Ilusi & Mode Horor (Tahap 4)
	Ending = {},   -- Bad Ending & True Ending (Tahap 5)

	NPCs = {
		NPC_1A = {
			Name = "mussid",
			Role = "Penghuni Kamar 1A - Anak Teknik Sipil",
			Accent = Color3.fromRGB(255, 190, 90),
			StartVariants = { "start_1", "start_2" },
			Nodes = {
				start_1 = {
					Emote = "nod",
					Text = {
						"Eh? Ada tamu? Sori, gue kira tadi Raka. Masuk aja, santai... eh tapi jangan masuk kamar ya, haha.",
						"Gue mussid, kamar 1A. Kamu temennya Raka yang nginep di 3B kan? Dia cerita katanya mau ngajak temen-temennya main ke sini.",
					},
					Choices = {
						{ label = "Raka memang tinggal di kamar 3B?", next = "raka" },
						{ label = "Di sini aman, kan?", next = "aman" },
						{ label = "Udah berapa lama kamu tinggal di kos ini?", next = "lama" },
						{ label = "Pamit dulu, ya.", next = nil },
					},
				},
				start_2 = {
					Emote = "nod",
					Text = {
						"Lah, balik lagi? Bingung ya cari Raka? Dari tadi dia gak keliatan sih.",
						"Tapi bener deh, kalau udah jam segini biasanya dia udah balik. Mungkin ke warung dulu.",
					},
					Choices = {
						{ label = "Raka memang tinggal di kamar 3B?", next = "raka" },
						{ label = "Di sini aman, kan?", next = "aman" },
						{ label = "Udah berapa lama kamu tinggal di kos ini?", next = "lama" },
						{ label = "Pamit dulu, ya.", next = nil },
					},
				},
				raka = {
					Emote = "think",
					Text = {
						"Iya, 3B itu kamar paling ujung di lantai 1. Dulu sempat kosong lama, terus tiba-tiba ada yang nempatin. Raka orangnya kalem, agak pendiam.",
						"Anehnya... dia pernah ngomong sendiri di depan kamarnya. Kayak ngobrol sama someone di dalem. Gue tanya, katanya cuma ngafalin materi. Ya udah, gue diem aja.",
					},
					Choices = {
						{ label = "Tanya hal lain.", next = "menu" },
						{ label = "Pamit dulu, ya.", next = nil },
					},
				},
				aman = {
					Emote = "nod",
					Text = {
						"Aman? Ya aman dong. Kos ini paling murah di daerah sini, makanya gue kerasan. Lagian Pak Makoto tiap malem jaga di pos depan.",
						"Cuma ya... jangan keluyuran pas udah jam sepuluh. Bukan karena apa-apa, gerbangnya suka dikunci sendiri. Tanya aja sama Pak Makoto.",
					},
					Choices = {
						{ label = "Tanya hal lain.", next = "menu" },
						{ label = "Pamit dulu, ya.", next = nil },
					},
				},
				lama = {
					Emote = "think",
					Text = {
						"Gue? Udah... hmm. Empat hari? Eh empat tahun, maksud gue. Haha, maaf, gue gampang lupa kalau lagi begadang ngerjain gambar.",
						"Tapi gue inget kok pertama kali masuk sini: kamarnya semuanya kosong, cuma gue yang isi. Terus lama-lama ramai sendiri. Seru kan?",
					},
					Choices = {
						{ label = "Tanya hal lain.", next = "menu" },
						{ label = "Pamit dulu, ya.", next = nil },
					},
				},
				menu = {
					Text = { "Mau tanya apa lagi?" },
					Choices = {
						{ label = "Soal Raka dan kamar 3B.", next = "raka" },
						{ label = "Soal keamanan kos ini.", next = "aman" },
						{ label = "Soal lama kamu tinggal.", next = "lama" },
						{ label = "Udah cukup, pamit dulu.", next = nil },
					},
				},
			},
		},

		NPC_1B = {
			Name = "ujan",
			Role = "Penghuni Kamar 1B - Anak Sastra",
			Accent = Color3.fromRGB(255, 150, 170),
			StartVariants = { "start_1", "start_2" },
			Nodes = {
				start_1 = {
					Emote = "nod",
					Text = {
						"Oh... hi. Maaf, gue lagi males bangun. Kamar gue agak berantakan, jangan diliatin ya.",
						"Gue ujan, kamar 1B. Kamu yang dari kampus bareng Raka, ya? Dia bilang mau ada temen-temennya dateng malam ini.",
					},
					Choices = {
						{ label = "Kamu kenal Raka?", next = "raka" },
						{ label = "Katanya kos ini angker? Bener gak?", next = "angker" },
						{ label = "Kamu sering denger suara aneh?", next = "suara" },
						{ label = "Pamit dulu, ya.", next = nil },
					},
				},
				start_2 = {
					Emote = "nod",
					Text = {
						"Kamu masih di sini? Gue kira tadi udah pada pulang.",
						"Btw, kalau denger suara cewek nangis dari kamar mandi... itu bukan gue. Gue di kamar terus, males keluar.",
					},
					Choices = {
						{ label = "Kamu kenal Raka?", next = "raka" },
						{ label = "Katanya kos ini angker? Bener gak?", next = "angker" },
						{ label = "Kamu sering denger suara aneh?", next = "suara" },
						{ label = "Pamit dulu, ya.", next = nil },
					},
				},
				raka = {
					Emote = "think",
					Text = {
						"Raka? Kadang dia minjem buku catatan gue. Tapi aneh, dia balikinnya selalu pas tengah malem, ditaruh di depan pintu, terus langsung pergi.",
						"Terakhir ketemu dia... dia keliatan capek banget. Matanya merah. Gue kasih teh anget, tapi dia gak nyium, cuma diem aja natap gelasnya.",
					},
					Choices = {
						{ label = "Tanya hal lain.", next = "menu" },
						{ label = "Pamit dulu, ya.", next = nil },
					},
				},
				angker = {
					Emote = "shake",
					Text = {
						"Angker? Halah. Kata siapa? Kos ini baru, lho... eh, atau tua ya? Gimana ya ngerasainnya kayak dua-duanya.",
						"Tapi kalau kamu lihat cermin di kamar mandi berkabut padahal gak ada yang mandi... jangan diusap. Serius.",
					},
					Choices = {
						{ label = "Tanya hal lain.", next = "menu" },
						{ label = "Pamit dulu, ya.", next = nil },
					},
				},
				suara = {
					Emote = "think",
					Text = {
						"Pernah. Kayak ada yang manggil nama gue dari lorong. Suaranya persis mamak gue. Tapi mamak gue di Jawa, gak mungkin ke sini.",
						"Gue sempet buka pintu. Gak ada siapa-siapa. Cuma ada air bekas kaki basah... ngarah ke kamar 3B.",
					},
					Choices = {
						{ label = "Tanya hal lain.", next = "menu" },
						{ label = "Pamit dulu, ya.", next = nil },
					},
				},
				menu = {
					Text = { "Ada lagi yang mau ditanyain?" },
					Choices = {
						{ label = "Soal Raka.", next = "raka" },
						{ label = "Soal kos angker.", next = "angker" },
						{ label = "Soal suara aneh.", next = "suara" },
						{ label = "Udah cukup, pamit dulu.", next = nil },
					},
				},
			},
		},

		NPC_1C = {
			Name = "hilderan",
			Role = "Penghuni Kamar 1C - Penjaga Dapur Bersama",
			Accent = Color3.fromRGB(255, 160, 70),
			StartVariants = { "start_1", "start_2" },
			Nodes = {
				start_1 = {
					Emote = "wave",
					Text = {
						"Wih, ada tamu! Sori ya gue lagi ngunyah. Indomie goreng, mau? Bumbunya tinggal satu, tapi gue bisa bagi dua. Eh, gak usah deh.",
						"Gue hilderan, kamar 1C. Kamu temennya Raka? Anaknya bilang tamu-tamunya bakal mampir ke dapur. Katanya sih gue yang masak buat kalian.",
					},
					Choices = {
						{ label = "Dapur ini dipakai bareng-bareng ya?", next = "dapur" },
						{ label = "Kamu tahu Raka ke mana perginya?", next = "raka" },
						{ label = "Kok cuma kamu yang di dapur?", next = "sendiri" },
						{ label = "Pamit dulu, ya.", next = nil },
					},
				},
				start_2 = {
					Emote = "nod",
					Text = {
						"Lah, kamu lagi? Dapur masih rapi kan? Bagus lah, kemarin gue masak, piringnya besok lusa baru dicuci. Males.",
						"Kalau laper ambil aja di kulkas. Tapi... jangan buka wadah yang ditutup plastik hitam ya. Itu bukan punya gue.",
					},
					Choices = {
						{ label = "Dapur ini dipakai bareng-bareng ya?", next = "dapur" },
						{ label = "Kamu tahu Raka ke mana perginya?", next = "raka" },
						{ label = "Kok cuma kamu yang di dapur?", next = "sendiri" },
						{ label = "Pamit dulu, ya.", next = nil },
					},
				},
				dapur = {
					Emote = "think",
					Text = {
						"Iya, semua penghuni bebas pakai dapur ini. Tapi kompor yang kanan jangan dipake. Nyalanya suka telat... atau malah gak mau mati.",
						"Yang masak paling rajin sih Raka. Ada kalanya dia masak empat porsi, padahal dia tinggal sendiri. Katanya buat temen-temennya. Nah, kalian kan dateng.",
					},
					Choices = {
						{ label = "Tanya hal lain.", next = "menu" },
						{ label = "Pamit dulu, ya.", next = nil },
					},
				},
				raka = {
					Emote = "nod",
					Text = {
						"Barusan dia ke sini kok, ambil air minum. Katanya mau nungguin kalian di depan. Lho? Kalian kan udah di sini. Aneh.",
						"Yah, mungkin dia ke parkiran, atau ke kamar mandi. Coba cek aja. Jangan lama-lama, nanti dimarahin Pak Makoto.",
					},
					Choices = {
						{ label = "Tanya hal lain.", next = "menu" },
						{ label = "Pamit dulu, ya.", next = nil },
					},
				},
				sendiri = {
					Emote = "think",
					Text = {
						"Cuma gue? Biasanya rame kok, di meja panjang itu sering rame-rame. Kalian gak lihat ada yang lain?",
						"Eh... kalian kan lihat ada yang lain? Kan? ... Mungkin gue kurang tidur doang. Haha. Indomie-nya udah gak enak dimakan.",
					},
					Choices = {
						{ label = "Tanya hal lain.", next = "menu" },
						{ label = "Pamit dulu, ya.", next = nil },
					},
				},
				menu = {
					Text = { "Apa lagi?" },
					Choices = {
						{ label = "Soal dapur bersama.", next = "dapur" },
						{ label = "Soal Raka.", next = "raka" },
						{ label = "Soal penghuni lain di dapur.", next = "sendiri" },
						{ label = "Udah cukup, pamit dulu.", next = nil },
					},
				},
			},
		},

		NPC_2A = {
			Name = "hosshim",
			Role = "Penghuni Kamar 2A - Anak Akuntansi",
			Accent = Color3.fromRGB(130, 200, 255),
			StartVariants = { "start_1", "start_2" },
			Nodes = {
				start_1 = {
					Emote = "nod",
					Text = {
						"Halo. Pelan-pelan aja buka pintunya, gue lagi begadang ngerjain laporan. Nama gue hosshim, kamar 2A.",
						"Kamu temen Raka? Dia anaknya baik sih. Baru nyamperin gue kemarin, nanya soal kamar kosong di lantai 2.",
					},
					Choices = {
						{ label = "Raka nanya kamar kosong?", next = "raka" },
						{ label = "Lantai 2 ini kenapa ya, berasa aneh?", next = "lantai2" },
						{ label = "Ada aturan yang gak boleh dilanggar gak?", next = "aturan" },
						{ label = "Pamit dulu, ya.", next = nil },
					},
				},
				start_2 = {
					Emote = "nod",
					Text = {
						"Eh, masih di sini? Kirain udah pada turun ke bawah.",
						"Kalau lewat lorong, jangan lari. Langkahnya bakal kedengeran dua kali lipat. Gue udah coba... jangan ditiru.",
					},
					Choices = {
						{ label = "Raka nanya kamar kosong?", next = "raka" },
						{ label = "Lantai 2 ini kenapa ya, berasa aneh?", next = "lantai2" },
						{ label = "Ada aturan yang gak boleh dilanggar gak?", next = "aturan" },
						{ label = "Pamit dulu, ya.", next = nil },
					},
				},
				raka = {
					Emote = "think",
					Text = {
						"Iya, dia nanya kamar 2C yang kosong. Katanya buat calon temen-temennya. Terus dia ketawa. Gak lucu sih menurut gue.",
						"Gue kasih tahu dia, lantai 2 udah penuh. Dia diem aja... terus ngeliatin kamar 2C lama banget. Sebenernya di situ ada penghuninya, cuma gak pernah keluar.",
					},
					Choices = {
						{ label = "Tanya hal lain.", next = "menu" },
						{ label = "Pamit dulu, ya.", next = nil },
					},
				},
				lantai2 = {
					Emote = "think",
					Text = {
						"Aneh gimana? Ya... lampunya sering kedip, tapi belum pernah mati. Suara langkah di atas lantai 3 juga padahal lantai 3 katanya kosong.",
						"Kalau malem, jangan lihat ke jendela ujung lorong. Gue pernah lihat, ada yang melambai dari luar. Padahal jam segitu gak ada siapa-siapa di luar.",
					},
					Choices = {
						{ label = "Tanya hal lain.", next = "menu" },
						{ label = "Pamit dulu, ya.", next = nil },
					},
				},
				aturan = {
					Emote = "nod",
					Text = {
						"Aturan tertulis sih cuma satu: isi Buku Daftar Penghuni di pos satpam. Tapi yang gak tertulis: jam sepuluh malam, semua udah masuk kamar.",
						"Kamar 3B pengecualian katanya. Penghuninya boleh keluar malem... mau ke mana aja. Gak pernah ada yang berani macet-macetin dia.",
					},
					Choices = {
						{ label = "Tanya hal lain.", next = "menu" },
						{ label = "Pamit dulu, ya.", next = nil },
					},
				},
				menu = {
					Text = { "Mau nanya apa lagi?" },
					Choices = {
						{ label = "Soal Raka dan kamar 2C.", next = "raka" },
						{ label = "Soal lantai 2.", next = "lantai2" },
						{ label = "Soal aturan kos.", next = "aturan" },
						{ label = "Udah cukup, pamit dulu.", next = nil },
					},
				},
			},
		},

		NPC_2B = {
			Name = "jupit",
			Role = "Penghuni Kamar 2B - Anak Psikologi",
			Accent = Color3.fromRGB(190, 160, 255),
			StartVariants = { "start_1", "start_2" },
			Nodes = {
				start_1 = {
					Emote = "nod",
					Text = {
						"Eh... iya? Maaf gue lagi rebahan. Nama gue jupit, kamar 2B. Kamu temen Raka ya? Dia pernah cerita soal kalian.",
						"Katanya dia pengen kalian lihat kos ini. Katanya lagi... biar lengkap. Maksudnya biar rame kali ya?",
					},
					Choices = {
						{ label = "Kamu dekat sama Raka?", next = "raka" },
						{ label = "Kamu pernah baca Buku Daftar Penghuni?", next = "buku" },
						{ label = "Apa maksudnya 'biar lengkap'?", next = "lengkap" },
						{ label = "Pamit dulu, ya.", next = nil },
					},
				},
				start_2 = {
					Emote = "nod",
					Text = {
						"Kamu balik lagi ya. Gue seneng ada yang ngajak ngomong. Di sini kalau malem sepi banget.",
						"Kadang gue ngitung penghuni yang lewat lorong. Hasilnya... selalu beda. Mungkin gue salah ngitung. Semoga aja gue yang salah.",
					},
					Choices = {
						{ label = "Kamu dekat sama Raka?", next = "raka" },
						{ label = "Kamu pernah baca Buku Daftar Penghuni?", next = "buku" },
						{ label = "Apa maksudnya 'biar lengkap'?", next = "lengkap" },
						{ label = "Pamit dulu, ya.", next = nil },
					},
				},
				raka = {
					Emote = "think",
					Text = {
						"Kami sekantor waktu kepanitiaan kampus. Anaknya pendiem, tapi kalau udah deket gampang banget percaya sama orang.",
						"Makanya gue agak khawatir waktu dia pindah ke sini. Dia bilang lingkungannya tenang banget. Terlalu tenang, katanya.",
					},
					Choices = {
						{ label = "Tanya hal lain.", next = "menu" },
						{ label = "Pamit dulu, ya.", next = nil },
					},
				},
				buku = {
					Emote = "think",
					Text = {
						"Pernah. Aku bantu Pak Makoto nulis-nulis di situ. Semua penghuni lantai 1 dan 2 tercatat, kamar per kamar.",
						"Tapi waktu aku nyari nama sendiri... gak ada. Aku nanya Pak Makoto, dia cuma ketawa. Kayaknya udah lama banget aku gak lihat Buku itu diisi.",
					},
					Choices = {
						{ label = "Tanya hal lain.", next = "menu" },
						{ label = "Pamit dulu, ya.", next = nil },
					},
				},
				lengkap = {
					Emote = "nod",
					Text = {
						"Maksudnya? Gak tahu. Kadang orang bilang lengkap kalau semua kursi udah keisi, semua kamar udah ada penghuninya.",
						"Sekarang tinggal beberapa kamar yang kosong kan? Setelah kalian dateng... kayaknya kamar kalian juga udah disiapin. Eh, maksud gue... semoga kalian betah.",
					},
					Choices = {
						{ label = "Tanya hal lain.", next = "menu" },
						{ label = "Pamit dulu, ya.", next = nil },
					},
				},
				menu = {
					Text = { "Ada lagi?" },
					Choices = {
						{ label = "Soal Raka.", next = "raka" },
						{ label = "Soal Buku Daftar Penghuni.", next = "buku" },
						{ label = "Soal arti 'biar lengkap'.", next = "lengkap" },
						{ label = "Udah cukup, pamit dulu.", next = nil },
					},
				},
			},
		},

		NPC_2D = {
			Name = "gaxra",
			Role = "Penghuni Kamar 2C - Anak Informatika",
			Accent = Color3.fromRGB(120, 230, 200),
			StartVariants = { "start_1", "start_2" },
			Nodes = {
				start_1 = {
					Emote = "wave",
					Text = {
						"Yo! Masuk, masuk. Gue gaxra, kamar 2C. Lagi nungguin match, tapi pada offline semua. Kamu temen Raka? Sini duduk, eh tapi kursinya cuma satu.",
						"Raka bilang kalian bakal dateng malem ini. Katanya mau ngecek kos baru. Kos baru apanya, ini kos lama banget woy. Gue dari SMEA aja udah ada.",
					},
					Choices = {
						{ label = "Kamu tahu soal kamar 3B?", next = "raka" },
						{ label = "Gimana sinyal dan internet di sini?", next = "internet" },
						{ label = "Kamu pernah lihat hal-hal aneh?", next = "aneh" },
						{ label = "Pamit dulu, ya.", next = nil },
					},
				},
				start_2 = {
					Emote = "nod",
					Text = {
						"Eh, belom pulang? Sinyal ilang ya? Iya, tiap malem gini emang suka ngadat.",
						"Coba aja naik ke balkon, kadang di situ ada sinyal. Tapi jangan ngaca di kaca jendela ya. Itu... eh, becanda. Haha. Becanda.",
					},
					Choices = {
						{ label = "Kamu tahu soal kamar 3B?", next = "raka" },
						{ label = "Gimana sinyal dan internet di sini?", next = "internet" },
						{ label = "Kamu pernah lihat hal-hal aneh?", next = "aneh" },
						{ label = "Pamit dulu, ya.", next = nil },
					},
				},
				raka = {
					Emote = "think",
					Text = {
						"3B? Itu kamar paling ujung, dulu sempet ke-seal. Eh, gak, gak di-seal, cuma dikunci lama. Terus tiba-tiba ada penghuni baru, Raka.",
						"Gue sempet iseng buka riwayat chat sama dia. Dia nanya kenapa semua orang di sini keliatan sama. Gak ngerti gue maksudnya. Dia juga gak jawab pas gue tanya.",
					},
					Choices = {
						{ label = "Tanya hal lain.", next = "menu" },
						{ label = "Pamit dulu, ya.", next = nil },
					},
				},
				internet = {
					Emote = "nod",
					Text = {
						"WiFi-nya cepet dari jam 6 sampai jam 9. Lewat dari itu... putus. Kadang muncul notifikasi aneh di HP gue: ada 1 perangkat lain terhubung, padahal gue lagi sendirian.",
						"Kalau kalian mau keluar malem-malem, siapin sinyal dari sekarang. Gerbangnya suka gak bisa dibuka lewat jam sepuluh.",
					},
					Choices = {
						{ label = "Tanya hal lain.", next = "menu" },
						{ label = "Pamit dulu, ya.", next = nil },
					},
				},
				aneh = {
					Emote = "think",
					Text = {
						"Banyaklah. Kayak jam 3 pagi ada yang ketuk pintu, padahal gue di lantai 2 dan gak ada tangga di luar. Terus gue denger suara Raka di lorong... ngajak-ngajak nama kalian.",
						"Gak, gak, gue becanda. Kok muka kalian serius banget? Haha... hah.",
					},
					Choices = {
						{ label = "Tanya hal lain.", next = "menu" },
						{ label = "Pamit dulu, ya.", next = nil },
					},
				},
				menu = {
					Text = { "Ada lagi?" },
					Choices = {
						{ label = "Soal Raka dan kamar 3B.", next = "raka" },
						{ label = "Soal sinyal dan internet.", next = "internet" },
						{ label = "Soal hal-hal aneh.", next = "aneh" },
						{ label = "Udah cukup, pamit dulu.", next = nil },
					},
				},
			},
		},

		NPC_Satpam = {
			Name = "Makoto",
			Role = "Satpam Kos Putra Melati",
			Accent = Color3.fromRGB(255, 215, 120),
			StartVariants = { "start_1", "start_2" },
			Nodes = {
				start_1 = {
					Emote = "wave",
					Text = {
						"Malam, Mas. Mau ngobrol sama Pak Makoto? Silakan. Bapak lagi jaga di pos. Jangan masukin kaki ke dalam aja ya, ini bukan kamar.",
						"Kalian temennya Raka, bukan? Anak 3B itu. Dia titip pesen: kalau kalian nyari dia, tunggu aja. Dia paling suka ngilang di tengah obrolan.",
					},
					Choices = {
						{ label = "Pak, boleh tahu peraturan kos?", next = "aturan" },
						{ label = "Kamar 3B kenapa khusus?", next = "raka" },
						{ label = "Soal Buku Daftar Penghuni...", next = "buku" },
						{ label = "Soal pemilik kos ini...", next = "pemilik" },
						{ label = "Pamit dulu, Pak.", next = nil },
					},
				},
				start_2 = {
					Emote = "nod",
					Text = {
						"Eh, Mas yang tadi. Masih keliling aja? Bagus, masih ada waktu.",
						"Sini-sini, Bapak lagi sepi. Gak ada yang lewat dari jam sembilan. Biasanya ramai. Sekarang mah cuma kedengeran langkah, orangnya siapa gak kelihatan.",
					},
					Choices = {
						{ label = "Pak, boleh tahu peraturan kos?", next = "aturan" },
						{ label = "Kamar 3B kenapa khusus?", next = "raka" },
						{ label = "Soal Buku Daftar Penghuni...", next = "buku" },
						{ label = "Soal pemilik kos ini...", next = "pemilik" },
						{ label = "Pamit dulu, Pak.", next = nil },
					},
				},
				aturan = {
					Emote = "nod",
					Text = {
						"Aturan pertama: tamu wajib ngisi Buku Daftar Penghuni di meja itu. Yang nulis nama, berarti setuju jadi penghuni. Eh... maksud Bapak, setuju ikut aturan.",
						"Aturan kedua: gerbang ditutup jam sepuluh malam. Bapak yang kunci, pakai kunci yang ada di papan itu. Aturan ketiga: kalau lampu mati, jangan teriak. Teriak bikin mereka penasaran.",
					},
					Choices = {
						{ label = "Tanya hal lain, Pak.", next = "menu" },
						{ label = "Pamit dulu, Pak.", next = nil },
					},
				},
				raka = {
					Emote = "think",
					Text = {
						"Kamar 3B? Itu kamar terakhir di lantai satu. Dulu penghuninya ganti terus. Bahasa halusnya: belum kerasan. Baru Raka ini yang betah. Anaknya kalem, gak banyak nuntut.",
						"Cuma ya... pernah Bapak lihat dia ngobrol di depan kamar 3B, padahal pintunya ketutup rapat. Bapak tanya ngobrol sama siapa, dia jawab sama calon temen gue. Ada-ada aja anak itu.",
					},
					Choices = {
						{ label = "Tanya hal lain, Pak.", next = "menu" },
						{ label = "Pamit dulu, Pak.", next = nil },
					},
				},
				buku = {
					Emote = "nod",
					Text = {
						"Buku itu penting, Mas. Semua yang pernah nginep wajib tercatat. Kalau ada nama yang hilang dari buku... berarti dia udah bukan tamu lagi.",
						"Bapak jaga di sini udah tujuh tahun. Baru sekali Bapak lihat buku itu halamannya nambah sendiri waktu gak ada yang megang pulpen.",
					},
					Choices = {
						{ label = "Tanya hal lain, Pak.", next = "menu" },
						{ label = "Pamit dulu, Pak.", next = nil },
					},
				},
				pemilik = {
					Emote = "think",
					Text = {
						"Yang punya kos? Jujur, Bapak belum pernah ketemu orangnya. Gajian lewat amplop di laci meja. Perintah juga lewat tulisan yang ditaruh di situ.",
						"Tulisan terakhir cuma satu kalimat: jangan pernah tinggalin kamar 3B kosong. Ya udah, Bapak turutin aja. Toh Bapak cuma disuruh jaga.",
					},
					Choices = {
						{ label = "Tanya hal lain, Pak.", next = "menu" },
						{ label = "Pamit dulu, Pak.", next = nil },
					},
				},
				menu = {
					Text = { "Mau tanya apa lagi, Mas?" },
					Choices = {
						{ label = "Peraturan kos.", next = "aturan" },
						{ label = "Kamar 3B.", next = "raka" },
						{ label = "Buku Daftar Penghuni.", next = "buku" },
						{ label = "Pemilik kos.", next = "pemilik" },
						{ label = "Udah cukup, Pak. Pamit dulu.", next = nil },
					},
				},
			},
		},
	},
}

-- Revisi NPC 2: peta penghuni mengikuti daftar karakter terbaru (2C, 3A, 3B) dan NPC_2D dihapus.
do
	local old2D = Config.NPCs.NPC_2D
	Config.NPCs.NPC_2D = nil
	if old2D then
		old2D.Role = "Penghuni Kamar 2C - Anak Informatika"
		local s1 = old2D.Nodes.start_1
		if s1 and s1.Text then
			for i, line in ipairs(s1.Text) do
				s1.Text[i] = string.gsub(line, "kamar 2D", "kamar 2C")
			end
		end
		Config.NPCs.NPC_2C = old2D
	end

	Config.NPCs.NPC_3A = {
		Name = "delulu",
		Role = "Penghuni Kamar 3A - Anak Desain Komunikasi",
		Accent = Color3.fromRGB(255, 168, 190),
		StartVariants = { "start_1", "start_2" },
		Nodes = {
			start_1 = {
				Emote = "nod",
				Text = {
					"Eh? Ada yang nyari Raka? Dia di 3B, ujung lorong situ. Tapi... kalau pintunya ketutup, jangan diketuk keras-keras ya.",
					"Gue delulu, kamar 3A. Lagi ngerjain tugas desain, tapi laptop gue malah nge-print foto koridor lantai tiga terus. Aneh, kan?",
				},
				Choices = {
					{ label = "Kamu tahu soal kamar 3B?", next = "raka" },
					{ label = "Lantai tiga selalu seram gini?", next = "lantai" },
					{ label = "Ada yang aneh sama laptop kamu?", next = "laptop" },
					{ label = "Pamit dulu, ya.", next = nil },
				},
			},
			start_2 = {
				Emote = "think",
				Text = {
					"Psst... pelan-pelan aja ngomongnya. Penghuni kamar sebelah tuh sensitif sama suara. Eh, tapi kayaknya kamarnya kosong, ya?",
					"Gue delulu, 3A. Kalian temennya Raka yang baru itu, kan? Dia sering ngelamun di balkon sendirian.",
				},
				Choices = {
					{ label = "Kamu tahu soal kamar 3B?", next = "raka" },
					{ label = "Lantai tiga selalu seram gini?", next = "lantai" },
					{ label = "Ada yang aneh sama laptop kamu?", next = "laptop" },
					{ label = "Pamit dulu, ya.", next = nil },
				},
			},
			raka = {
				Emote = "think",
				Text = {
					"Raka... anaknya fine-fine aja, tapi makin hari makin pucet. Terakhir gue lihat dia ngobrol sendiri di depan pintu 3B, kayak ada yang nemenin.",
					"Gue sempet denger dia bilang 'hari kelima'. Gak ngerti maksudnya apa. Kalau kalian nemu dia, ajak dia turun aja.",
				},
				Choices = {
					{ label = "Tanya hal lain.", next = "menu" },
					{ label = "Pamit dulu, ya.", next = nil },
				},
			},
			lantai = {
				Emote = "shake",
				Text = {
					"Jangan ke balkon malem-malem. Dari jendela kamar gue, gue pernah lihat seseorang berdiri di ujung lorong... padahal gak ada pintu di situ.",
					"Terus tiap jam sepuluh lewat, gue denger gerbang dikunci berisik banget, padahal gak ada yang lewat. Ya... gue sekarang nutup jendela dari jam segitu.",
				},
				Choices = {
					{ label = "Tanya hal lain.", next = "menu" },
					{ label = "Pamit dulu, ya.", next = nil },
				},
			},
			laptop = {
				Emote = "nod",
				Text = {
					"Tugas gue desain poster buat kampus. Tapi tiap gue tinggal ke kamar mandi, hasilnya berubah jadi gambar lorong gelap. Ada tulisan kecil di pojok: 'jangan tinggalin 3B'.",
					"Gue udah coba hapus, malah muncul folder baru. Isinya foto kalian bertiga... padahal kalian baru dateng, kan? Eh, kalian berapa orang sih?",
				},
				Choices = {
					{ label = "Tanya hal lain.", next = "menu" },
					{ label = "Pamit dulu, ya.", next = nil },
				},
			},
			menu = {
				Text = { "Masih penasaran?" },
				Choices = {
					{ label = "Soal Raka dan kamar 3B.", next = "raka" },
					{ label = "Soal lantai tiga.", next = "lantai" },
					{ label = "Soal laptop kamu.", next = "laptop" },
					{ label = "Udah cukup, pamit dulu.", next = nil },
				},
			},
		},
	}

	Config.NPCs.NPC_3B = {
		Name = "Raka",
		Role = "Penghuni Kamar 3B - Teman Sekampus",
		Accent = Color3.fromRGB(255, 186, 112),
		StartVariants = { "start_1", "start_2" },
		Nodes = {
			start_1 = {
				Emote = "wave",
				Text = {
					"Eh, kalian beneran dateng! Hahaha, masuk, masuk. Ya... gak usah masuk kamar juga gak apa-apa, liat-liat dari sini aja.",
					"Gue Raka. Kamar gue 3B, paling ujung. Sori agak berantakan, akhir-akhir ini gue susah banget beresin apa-apa. Rasanya... capek terus.",
				},
				Choices = {
					{ label = "Kenapa pindah ke kos ini?", next = "kos" },
					{ label = "Kamu keliatan pucat, gak apa-apa?", next = "pucat" },
					{ label = "Ada apa di kamar 3B?", next = "kamar" },
					{ label = "Kita keliling dulu, ya.", next = nil },
				},
			},
			start_2 = {
				Emote = "nod",
				Text = {
					"Oh, udah pada nyampe. Kirain gue harus nunggu lebih lama. Silakan duduk... eh, kursinya cuma satu. Hehe.",
					"Kalian beneran temen gue, ya? Bagus. Soalnya belakangan ini gue kadang lupa siapa yang beneran ada di sini dan siapa yang cuma... suara.",
				},
				Choices = {
					{ label = "Kenapa pindah ke kos ini?", next = "kos" },
					{ label = "Kamu keliatan pucat, gak apa-apa?", next = "pucat" },
					{ label = "Ada apa di kamar 3B?", next = "kamar" },
					{ label = "Kita keliling dulu, ya.", next = nil },
				},
			},
			kos = {
				Emote = "nod",
				Text = {
					"Murah banget, kan? Tiga ratus ribu sebulan, udah dapat kamar mandi dalem. Awalnya gue mikir ini rezeki. Sekarang gue mikir... kenapa bisa semurah ini?",
					"Katanya pemiliknya gak pernah kelihatan. Semua urusan lewat amplop dan tulisan. Kalian mau ke dapur? Di situ ada yang jualan Indomie, kok. Enak, murah.",
				},
				Choices = {
					{ label = "Tanya hal lain.", next = "menu" },
					{ label = "Pamit dulu, ya.", next = nil },
				},
			},
			pucat = {
				Emote = "think",
				Text = {
					"Pucet? Ah, paling kurang tidur. Tiap malem gue denger suara orang ngobrol di dalem tembok. Kata mereka gue harus 'cepat'.",
					"Gue udah sempet mau pergi ke klinik, tapi pas nyampe gerbang... gerbangnya ketutup sendiri. Jam sepuluh lewat dikit, lho. Aneh, kan?",
				},
				Choices = {
					{ label = "Tanya hal lain.", next = "menu" },
					{ label = "Pamit dulu, ya.", next = nil },
				},
			},
			kamar = {
				Emote = "think",
				Text = {
					"Kamar gue? Ada apa-apa? Mejanya penuh catatan... catatan kecil yang gue tulis sendiri tiap malem. Tapi tulisan tangan gue makin lama makin susah dibaca.",
					"Kalau kalian mau lihat, liat aja nanti pas gue udah keluar. Gue mau pergi bentar beli makan. Kunci gerbang... gampang, kok. Tenang aja.",
				},
				Choices = {
					{ label = "Tanya hal lain.", next = "menu" },
					{ label = "Pamit dulu, ya.", next = nil },
				},
			},
			menu = {
				Text = { "Ada lagi yang mau ditanya? Cepetan, gue kayaknya harus pergi bentar." },
				Choices = {
					{ label = "Kenapa pindah ke kos ini?", next = "kos" },
					{ label = "Kamu keliatan pucat, gak apa-apa?", next = "pucat" },
					{ label = "Ada apa di kamar 3B?", next = "kamar" },
					{ label = "Kita keliling dulu, ya.", next = nil },
				},
			},
		},
	}
end
-- Revisi NPC 3: aktivitas harian tiap NPC (dipakai AI client & label aktivitas di atas kepala).
do
	local function act(kind, label, dur)
		return { kind = kind, label = label, dur = dur }
	end
	local schedules = {
		NPC_1A = { act("write", "menggambar denah jembatan", 18), act("think", "mikir struktur bangunan", 9), act("read", "baca buku teknik", 12) },
		NPC_1B = { act("read", "baca novel gothic", 16), act("phone", "lihat referensi di HP", 10), act("think", "melamun", 8) },
		NPC_1C = { act("eat", "makan malam di dapur", 15), act("phone", "buka resep di HP", 10), act("think", "ngecek stok Indomie", 8) },
		NPC_2A = { act("write", "ngitung laporan akuntansi", 17), act("read", "baca buku ledger", 11), act("think", "mikir neraca", 9) },
		NPC_2B = { act("read", "baca buku psikologi", 15), act("phone", "catat observasi di HP", 11), act("think", "merenung", 8) },
		NPC_2C = { act("type", "ngoding lewat HP", 17), act("phone", "lihat HP", 9), act("think", "mikir bug", 8) },
		NPC_3A = { act("write", "menggambar sketsa", 16), act("think", "cari ide desain", 9), act("phone", "lihat referensi", 10) },
		NPC_3B = { act("phone", "lihat HP", 12), act("write", "nulis catatan harian", 14), act("think", "melamun", 8) },
		NPC_Satpam = { act("patrol", "jaga pos satpam", 24), act("patrol", "ngawasi halaman", 20) },
	}
	for name, list in pairs(schedules) do
		local npc = Config.NPCs[name]
		if npc then
			npc.Activities = list
		end
	end
end
return Config


