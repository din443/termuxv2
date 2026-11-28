#!/data/data/com.termux/files/usr/bin/bash

sed -i '/# TERMUXV2_START/,/# TERMUXV2_END/d' "$HOME/.bashrc" 2>/dev/null || true
rm -rf "$HOME/.termuxv2"

echo "termuxV2 berhasil dihapus."
