#!/data/data/com.termux/files/usr/bin/bash

CYAN='\033[1;36m'
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
RESET='\033[0m'

echo -e "${CYAN}"
echo "╔════════════════════════════════════════════╗"
echo "║           TERMUX V2 UNINSTALLER            ║"
echo "╚════════════════════════════════════════════╝"
echo -e "${RESET}"

echo -e "${YELLOW}[*] Removing termuxV2...${RESET}"

# Hapus konfigurasi autostart dari bashrc
if [ -f "$HOME/.bashrc" ]; then
    sed -i '/# TERMUXV2_START/,/# TERMUXV2_END/d' "$HOME/.bashrc"
fi

# Hapus file termuxV2
rm -rf "$HOME/.termuxv2"

echo
echo -e "${GREEN}✓ termuxV2 berhasil dihapus.${RESET}"
echo
echo "Restart Termux untuk kembali ke tampilan normal."
echo
