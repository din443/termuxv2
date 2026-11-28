#!/data/data/com.termux/files/usr/bin/bash

# =========================================================
# termuxV2 - DIN Terminal
# =========================================================

set -e

CYAN='\033[1;36m'
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
RED='\033[1;31m'
WHITE='\033[1;37m'
RESET='\033[0m'

clear

echo -e "${CYAN}"
cat <<'BANNER'
╔══════════════════════════════════════════════╗
║                                              ║
║              T E R M U X  V 2               ║
║                                              ║
║                 DIN TERMINAL                 ║
║                                              ║
╚══════════════════════════════════════════════╝
BANNER
echo -e "${RESET}"

echo -e "${YELLOW}[*] Installing requirements...${RESET}"

pkg update -y
pkg install -y git curl

mkdir -p "$HOME/.termuxv2"

cat > "$HOME/.termuxv2/terminal.sh" <<'EOF'
#!/data/data/com.termux/files/usr/bin/bash

CYAN='\033[1;36m'
BLUE='\033[1;34m'
GREEN='\033[1;32m'
RED='\033[1;31m'
YELLOW='\033[1;33m'
WHITE='\033[1;37m'
GRAY='\033[0;37m'
RESET='\033[0m'

info() {
    echo -e "${BLUE}╔══════════════════════════════════════════════╗${RESET}"
    echo -e "${BLUE}║${RESET}              ${WHITE}SYSTEM STATUS${RESET}                 ${BLUE}║${RESET}"
    echo -e "${BLUE}╠══════════════════════════════════════════════╣${RESET}"

    printf "${BLUE}║${RESET} ${GREEN}User        ${RESET}: %-28s ${BLUE}║${RESET}\n" \
        "$(whoami)"

    printf "${BLUE}║${RESET} ${GREEN}Device      ${RESET}: %-28s ${BLUE}║${RESET}\n" \
        "$(getprop ro.product.model 2>/dev/null)"

    printf "${BLUE}║${RESET} ${GREEN}Android     ${RESET}: %-28s ${BLUE}║${RESET}\n" \
        "$(getprop ro.build.version.release 2>/dev/null)"

    printf "${BLUE}║${RESET} ${GREEN}Architecture${RESET}: %-27s ${BLUE}║${RESET}\n" \
        "$(uname -m)"

    printf "${BLUE}║${RESET} ${GREEN}Time        ${RESET}: %-28s ${BLUE}║${RESET}\n" \
        "$(date '+%H:%M:%S')"

    echo -e "${BLUE}╚══════════════════════════════════════════════╝${RESET}"
}

banner() {
    clear

    echo -e "${CYAN}"

    cat <<'LOGO'
████████╗███████╗██████╗ ███╗   ███╗██╗   ██╗██╗  ██╗
╚══██╔══╝██╔════╝██╔══██╗████╗ ████║██║   ██║╚██╗██╔╝
   ██║   █████╗  ██████╔╝██╔████╔██║██║   ██║ ╚███╔╝
   ██║   ██╔══╝  ██╔══██╗██║╚██╔╝██║██║   ██║ ██╔██╗
   ██║   ███████╗██║  ██║██║ ╚═╝ ██║╚██████╔╝██╔╝ ██╗
   ╚═╝   ╚══════╝╚═╝  ╚═╝╚═╝     ╚═╝ ╚═════╝ ╚═╝  ╚═╝
                         V2
LOGO

    echo -e "${RESET}"

    info

    echo

    echo -e "${GREEN}● SYSTEM ONLINE${RESET}"
    echo -e "${GRAY}  DIN TERMINAL V2${RESET}"

    echo

    echo -e "${CYAN}┌──────────────────────────────────────────────┐${RESET}"
    echo -e "${CYAN}│${RESET}              ${WHITE}QUICK MENU${RESET}                  ${CYAN}│${RESET}"
    echo -e "${CYAN}├──────────────────────────────────────────────┤${RESET}"
    echo -e "${CYAN}│${RESET}  ${GREEN}[1]${RESET} System Information                   ${CYAN}│${RESET}"
    echo -e "${CYAN}│${RESET}  ${GREEN}[2]${RESET} Storage Information                  ${CYAN}│${RESET}"
    echo -e "${CYAN}│${RESET}  ${GREEN}[3]${RESET} Network Information                  ${CYAN}│${RESET}"
    echo -e "${CYAN}│${RESET}  ${GREEN}[4]${RESET} Refresh                              ${CYAN}│${RESET}"
    echo -e "${CYAN}│${RESET}  ${RED}[0]${RESET} Exit                                 ${CYAN}│${RESET}"
    echo -e "${CYAN}└──────────────────────────────────────────────┘${RESET}"

    echo
}

banner

while true; do

    echo -ne "${YELLOW}┌─[ ${CYAN}DIN@TERMUX${YELLOW} ]${RESET}\n"
    echo -ne "${YELLOW}└─➤ ${RESET}"

    read -r choice

    case "$choice" in

        1)
            echo
            info
            echo
            ;;

        2)
            echo
            echo -e "${CYAN}===== STORAGE INFORMATION =====${RESET}"
            df -h "$HOME"
            echo
            ;;

        3)
            echo
            echo -e "${CYAN}===== NETWORK INFORMATION =====${RESET}"

            echo -e "${GREEN}Network interfaces:${RESET}"

            ip addr 2>/dev/null | grep "inet " | head -10 \
                || echo "ip command unavailable"

            echo
            ;;

        4)
            banner
            ;;

        0)
            echo
            echo -e "${GREEN}Goodbye. 👋${RESET}"
            echo
            exit 0
            ;;

        *)
            echo
            echo -e "${RED}✖ Command tidak tersedia.${RESET}"
            echo
            ;;

    esac

done
EOF

chmod +x "$HOME/.termuxv2/terminal.sh"

touch "$HOME/.bashrc"

if ! grep -q "TERMUXV2_START" "$HOME/.bashrc"; then

cat >> "$HOME/.bashrc" <<'EOF'

# TERMUXV2_START
if [ -x "$HOME/.termuxv2/terminal.sh" ] && [ -z "$TERMUXV2_RUNNING" ]; then
    export TERMUXV2_RUNNING=1
    "$HOME/.termuxv2/terminal.sh"
    unset TERMUXV2_RUNNING
fi
# TERMUXV2_END

EOF

fi

echo
echo -e "${GREEN}╔════════════════════════════════════════════╗${RESET}"
echo -e "${GREEN}║       termuxV2 berhasil dipasang ✓        ║${RESET}"
echo -e "${GREEN}╚════════════════════════════════════════════╝${RESET}"
echo
echo -e "${WHITE}Jalankan sekarang:${RESET}"
echo
echo -e "${CYAN}source ~/.bashrc${RESET}"
echo
