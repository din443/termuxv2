#!/data/data/com.termux/files/usr/bin/bash

GREEN='\033[1;32m'
RED='\033[1;31m'
CYAN='\033[1;36m'
RESET='\033[0m'

echo
echo -e "${CYAN}[*] Resetting termuxV2...${RESET}"
echo

# Hapus terminal termuxV2
rm -rf "$HOME/.termuxv2"

# Hapus bagian TERMUXV2 dari .bashrc
if [ -f "$HOME/.bashrc" ]; then
    sed -i '/# TERMUXV2_START/,/# TERMUXV2_END/d' "$HOME/.bashrc"
fi

# Hapus command reset
rm -f "$PREFIX/bin/termuxv2-reset"

echo
echo -e "${GREEN}✓ termuxV2 berhasil di-reset.${RESET}"
echo -e "${GREEN}✓ Tampilan Termux dikembalikan ke awal.${RESET}"
echo

echo -e "${CYAN}Jalankan:${RESET}"
echo
echo "source ~/.bashrc"
echo
