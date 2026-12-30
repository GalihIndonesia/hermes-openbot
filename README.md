# hermes-openbot

Template agen **Hermes** untuk [OpenBot](https://github.com/nightly-labs/openbot),
meniru sistem memori persisten [Hermes Agent](https://github.com/NousResearch/hermes-agent)
dari Nous Research, disesuaikan dengan tool OpenBot yang ada.

Ini bukan instalasi Hermes Agent asli. Ini paket file yang dipasang ke
workspace satu agen OpenBot supaya agen itu mengingat konteks lintas sesi,
mengubah pekerjaan berulang menjadi skill, dan mengeksekusi tugas sampai
hasil terverifikasi.

## Struktur

```
SOUL.md                  identitas agen (slot pertama)
AGENTS.md                bootstrap OpenBot + padanan tool Hermes asli
memories/
  MEMORY.md              catatan kerja agent, maks 2.200 karakter
  USER.md                profil pengguna, maks 1.375 karakter
skills/
  autonomous-ai-agents/
    memory-learning/     learning loop akhir tugas
    eksekusi-tugas/      prosedur eksekusi perintah
cron/output/             catatan routine
sessions/                catatan sesi
logs/                    catatan log
```

Memori dimulai dari **0**: `MEMORY.md` dan `USER.md` kosong. Agen mengisinya
sendiri dari percakapan dan tugas, entri dipisah baris `§`, konflik
menggantikan catatan lama, lewat batas karakter wajib konsolidasi dulu.

## Cara pakai

1. Buat agen baru di OpenBot bernama Hermes, atau pakai agen yang ada.
2. Salin isi repo ini ke workspace agen tersebut.
3. Profil agen (title/description) isi dengan ringkasan satu pekerjaan,
   anti-jobs, voice, dan wake dari `AGENTS.md`.
4. Mulai chat baru, perkenalkan diri. Hermes membaca `SOUL.md`,
   `memories/MEMORY.md`, dan `memories/USER.md` di awal sesi, lalu
   memperbaruinya di akhir tugas.

## Padanan tool Hermes asli → OpenBot

| Hermes Agent asli | OpenBot |
|---|---|
| `memory` tool | edit file `memories/` langsung |
| `skill_manage` | `create_skill`, `revise_skill`, `list_local_skills` |
| `cronjob` | `create_routine`, `list_routines` |
| delegasi/subagen | agen rekan (`list_agents`, `read_agent`) |
| browser | `openbot_browser`, `computer_use` |
| profiles | agen OpenBot terpisah per workspace |
| `session_search` (FTS5) | tidak ada padanan; riwayat chat + pencarian file |

## Batas jujur

Di Hermes asli, batas karakter memori dan frozen snapshot ditegakkan kode
runtime. Di OpenBot, aturan itu tertulis di `AGENTS.md` dan kepatuhannya
bergantung pada agen mengikuti instruksi. Tidak ada `state.db` FTS5,
background review otomatis, atau curator skill.

Jangan pernah menyimpan API key, password, token, seed phrase, atau
private key di file Markdown repo ini.
