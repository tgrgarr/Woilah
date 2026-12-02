#!/data/data/com.termux/files/usr/bin/bash
# Update satu baris: ambil ulang repo Woilah, pasang dependensi, lalu jalankan bot.
# Pakai di Termux: bash update-line.sh   (atau salin baris di bawah langsung)
cd ~ && rm -rf Woilah && git clone https://github.com/tgrgarr/Woilah && cd Woilah && npm install; echo "exit=$?"; ls node_modules/axios >/dev/null 2>&1 && echo "axios ada" || echo "axios TIDAK ada"
