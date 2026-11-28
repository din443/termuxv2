# ⚡ termuxV2

> **DIN Terminal V2** — Custom terminal interface untuk Termux.

Terminal custom sederhana untuk Termux dengan tampilan DIN Terminal, informasi sistem, baterai, status charging, storage, network, quick menu, update, reset, uninstall, dan reinstall.

---

## 🚀 INSTALL

### Install termuxV2

Copy perintah berikut ke Termux:

```bash
pkg update -y && pkg install git -y && git clone https://github.com/din443/termuxv2.git && cd termuxv2 && chmod +x install.sh && bash install.sh
```

Setelah instalasi selesai:

```bash
source ~/.bashrc
```

Atau tutup Termux lalu buka kembali.

---

## ⚡ INSTALL SEKALI JALAN

Install dan langsung menjalankan termuxV2:

```bash
pkg update -y && pkg install git -y && git clone https://github.com/din443/termuxv2.git && cd termuxv2 && chmod +x install.sh && bash install.sh && source ~/.bashrc
```

---

# ✨ FEATURES

- ✓ DIN Terminal V2
- ✓ Custom terminal interface
- ✓ ASCII banner
- ✓ System Information
- ✓ Device Information
- ✓ Android Version
- ✓ Architecture
- ✓ Battery Percentage
- ✓ Charging Status
- ✓ Discharging Status
- ✓ Full Battery Status
- ✓ Storage Information
- ✓ Network Information
- ✓ Real-time Clock
- ✓ Quick Menu
- ✓ Custom Prompt
- ✓ Auto Start
- ✓ Refresh
- ✓ Update
- ✓ Reset
- ✓ Uninstall
- ✓ Reinstall

---

# 🔋 BATTERY

termuxV2 dapat menampilkan persentase baterai dan status baterai.

Contoh saat sedang dicas:

```text
Battery     : 85%
Status      : ⚡ Charging
```

Saat tidak dicas:

```text
Battery     : 84%
Status      : 🔋 Discharging
```

Saat baterai penuh:

```text
Battery     : 100%
Status      : 🔌 Full
```

Status yang didukung:

```text
⚡ Charging
🔋 Discharging
🔌 Full
● Not Charging
```

---

# 📊 SYSTEM INFORMATION

Pilih menu:

```text
[1] System Information
```

Informasi yang ditampilkan:

```text
User
Device
Android
Architecture
Battery
Status
Time
```

Contoh:

```text
╔══════════════════════════════════════════════╗
║              SYSTEM STATUS                  ║
╠══════════════════════════════════════════════╣
║ User        : u0_a123                        ║
║ Device      : Android Device                 ║
║ Android     : 16                             ║
║ Architecture: aarch64                        ║
║ Battery     : 85%                            ║
║ Status      : ⚡ Charging                    ║
║ Time        : 20:30:15                       ║
╚══════════════════════════════════════════════╝
```

---

# 📋 QUICK MENU

```text
┌──────────────────────────────────────────────┐
│              QUICK MENU                      │
├──────────────────────────────────────────────┤
│  [1] System Information                      │
│  [2] Storage Information                     │
│  [3] Network Information                     │
│  [4] Refresh                                 │
│  [0] Exit                                    │
└──────────────────────────────────────────────┘
```

---

# [1] SYSTEM INFORMATION

Masukkan:

```bash
1
```

Untuk melihat informasi sistem dan baterai.

---

# [2] STORAGE INFORMATION

Masukkan:

```bash
2
```

Untuk melihat penggunaan storage.

Contoh:

```text
Filesystem      Size  Used  Avail  Use%
/dev/...         20G   8G    12G   40%
```

---

# [3] NETWORK INFORMATION

Masukkan:

```bash
3
```

Untuk melihat interface network.

---

# [4] REFRESH

Masukkan:

```bash
4
```

Untuk memperbarui:

- Battery
- Charging Status
- System Information
- Time
- Terminal Display

---

# [0] EXIT

Masukkan:

```bash
0
```

Untuk keluar dari DIN Terminal V2.

---

# 🔌 TERMUX:API

termuxV2 menggunakan Termux:API untuk membaca informasi baterai.

Install package:

```bash
pkg install termux-api -y
```

Cek status baterai:

```bash
termux-battery-status
```

> Pada beberapa perangkat, aplikasi **Termux:API** juga perlu terpasang.

---

# 🔄 UPDATE

Untuk mengambil versi terbaru termuxV2 dari GitHub:

```bash
cd termuxv2 && git pull
```

Kemudian jalankan installer:

```bash
cd termuxv2 && bash install.sh
```

Aktifkan kembali:

```bash
source ~/.bashrc
```

---

## ⚡ UPDATE SEKALI JALAN

Update termuxV2 sekaligus memasang konfigurasi terbaru:

```bash
cd termuxv2 && git pull && chmod +x install.sh && bash install.sh && source ~/.bashrc
```

---

# 🔁 RESET

Untuk mengembalikan tampilan Termux seperti semula:

```bash
termuxv2-reset
```

Kemudian:

```bash
source ~/.bashrc
```

Atau keluar dari Termux:

```bash
exit
```

Kemudian buka kembali Termux.

### Reset akan menghapus:

```text
~/.termuxv2
```

dan konfigurasi autostart termuxV2 dari:

```text
~/.bashrc
```

### Reset tidak menghapus:

```text
File pribadi
Folder project
Package Termux
SSH key
Data Termux lainnya
```

---

# 🧹 RESET MANUAL

Jika command `termuxv2-reset` tidak tersedia:

```bash
rm -rf "$HOME/.termuxv2"
```

Hapus konfigurasi autostart:

```bash
sed -i '/# TERMUXV2_START/,/# TERMUXV2_END/d' "$HOME/.bashrc"
```

Hapus command reset:

```bash
rm -f "$PREFIX/bin/termuxv2-reset"
```

Kemudian:

```bash
source ~/.bashrc
```

---

# 🗑️ UNINSTALL

Masuk ke folder termuxV2:

```bash
cd termuxv2
```

Jalankan:

```bash
bash uninstall.sh
```

Kemudian:

```bash
source ~/.bashrc
```

> Uninstall tidak menghapus package Termux seperti Git, Curl, atau Termux:API.

---

# ♻️ REINSTALL

Jika ingin install ulang termuxV2 dari awal.

### 1. Hapus repository lama

```bash
rm -rf termuxv2
```

### 2. Clone kembali

```bash
git clone https://github.com/din443/termuxv2.git
```

### 3. Masuk folder

```bash
cd termuxv2
```

### 4. Install

```bash
chmod +x install.sh && bash install.sh
```

### 5. Aktifkan

```bash
source ~/.bashrc
```

---

# ⚡ REINSTALL SEKALI JALAN

Hapus versi lama dan install versi terbaru:

```bash
rm -rf termuxv2 && git clone https://github.com/din443/termuxv2.git && cd termuxv2 && chmod +x install.sh && bash install.sh && source ~/.bashrc
```

---

# 🔥 RESET + REINSTALL

Jika ingin membersihkan konfigurasi termuxV2 terlebih dahulu lalu install ulang:

```bash
termuxv2-reset 2>/dev/null || true
```

Hapus repository:

```bash
rm -rf termuxv2
```

Clone ulang:

```bash
git clone https://github.com/din443/termuxv2.git
```

Install:

```bash
cd termuxv2 && chmod +x install.sh && bash install.sh
```

Aktifkan:

```bash
source ~/.bashrc
```

---

# ⚡ RESET + REINSTALL SEKALI JALAN

```bash
termuxv2-reset 2>/dev/null || true; rm -rf termuxv2; git clone https://github.com/din443/termuxv2.git; cd termuxv2; chmod +x install.sh; bash install.sh; source ~/.bashrc
```

---

# 📦 REQUIREMENTS

Yang dibutuhkan:

```text
Android
Termux
Internet
Git
Curl
Termux:API
```

Install Git:

```bash
pkg install git -y
```

Install Curl:

```bash
pkg install curl -y
```

Install Termux API:

```bash
pkg install termux-api -y
```

---

# 📂 PROJECT STRUCTURE

```text
termuxv2/
├── install.sh
├── uninstall.sh
├── README.md
└── LICENSE
```

---

# 🛠️ COMMAND SUMMARY

### Install

```bash
pkg update -y && pkg install git -y && git clone https://github.com/din443/termuxv2.git && cd termuxv2 && chmod +x install.sh && bash install.sh
```

### Start

```bash
source ~/.bashrc
```

### Update

```bash
cd termuxv2 && git pull && chmod +x install.sh && bash install.sh && source ~/.bashrc
```

### Reset

```bash
termuxv2-reset
```

### Uninstall

```bash
cd termuxv2 && bash uninstall.sh && source ~/.bashrc
```

### Reinstall

```bash
rm -rf termuxv2 && git clone https://github.com/din443/termuxv2.git && cd termuxv2 && chmod +x install.sh && bash install.sh && source ~/.bashrc
```

### Manual Reset

```bash
rm -rf "$HOME/.termuxv2" && sed -i '/# TERMUXV2_START/,/# TERMUXV2_END/d' "$HOME/.bashrc" && rm -f "$PREFIX/bin/termuxv2-reset" && source ~/.bashrc
```

---

# 🌐 GITHUB

Repository:

```text
https://github.com/din443/termuxv2
```

---

# 👤 AUTHOR

**DIN443**

**DIN Terminal V2**

```text
SIMPLE • FAST • LIGHTWEIGHT
```

---

# 📄 LICENSE

MIT License

Copyright (c) 2026 DIN443

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files, to deal in the Software
without restriction, including without limitation the rights to use, copy,
modify, merge, publish, distribute, sublicense, and/or sell copies of the
Software, and to permit persons to whom the Software is furnished to do so,
subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
