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
pkg install -y git curl termux-api

mkdir -p "$HOME/.termuxv2"

# =========================================================
# DIN TERMINAL
# =========================================================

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

# =========================================================
# BATTERY
# =========================================================

get_battery() {

    BATTERY_PERCENT="N/A"
    BATTERY_STATUS="Unknown"

    if command -v termux-battery-status >/dev/null 2>&1; then

        BATTERY_DATA="$(termux-battery-status 2>/dev/null || true)"

        BATTERY_PERCENT="$(
            echo "$BATTERY_DATA" |
            grep -o '"percentage":[0-9]*' |
            cut -d: -f2 |
            head -1
        )"

        BATTERY_STATUS="$(
            echo "$BATTERY_DATA" |
            grep -o '"status":"[^"]*"' |
            cut -d'"' -f4 |
            head -1
        )"

    fi

    # Fallback Android
    if [ -z "$BATTERY_PERCENT" ] || [ "$BATTERY_PERCENT" = "N/A" ]; then

        if [ -r /sys/class/power_supply/battery/capacity ]; then
            BATTERY_PERCENT="$(cat /sys/class/power_supply/battery/capacity)"
        fi

    fi

    if [ -z "$BATTERY_STATUS" ] || [ "$BATTERY_STATUS" = "Unknown" ]; then

        if [ -r /sys/class/power_supply/battery/status ]; then
            BATTERY_STATUS="$(cat /sys/class/power_supply/battery/status)"
        fi

    fi

    [ -z "$BATTERY_PERCENT" ] && BATTERY_PERCENT="N/A"
    [ -z "$BATTERY_STATUS" ] && BATTERY_STATUS="Unknown"

    case "$BATTERY_STATUS" in

        Charging)
            BATTERY_STATE="⚡ Charging"
            ;;

        Discharging)
            BATTERY_STATE="🔋 Discharging"
            ;;

        Full)
            BATTERY_STATE="🔌 Full"
            ;;

        "Not charging"|"Not Charging")
            BATTERY_STATE="● Not Charging"
            ;;

        *)
            BATTERY_STATE="$BATTERY_STATUS"
            ;;

    esac
}

# =========================================================
# SYSTEM INFORMATION
# =========================================================

info() {

    get_battery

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

    printf "${BLUE}║${RESET} ${GREEN}Battery     ${RESET}: %-28s ${BLUE}║${RESET}\n" \
        "${BATTERY_PERCENT}%"

    printf "${BLUE}║${RESET} ${GREEN}Status      ${RESET}: %-28s ${BLUE}║${RESET}\n" \
        "${BATTERY_STATE}"

    printf "${BLUE}║${RESET} ${GREEN}Time        ${RESET}: %-28s ${BLUE}║${RESET}\n" \
        "$(date '+%H:%M:%S')"

    echo -e "${BLUE}╚══════════════════════════════════════════════╝${RESET}"
}

# =========================================================
# BANNER
# =========================================================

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

# =========================================================
# START
# =========================================================

banner

# =========================================================
# MENU
# =========================================================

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

            ip addr 2>/dev/null |
                grep "inet " |
                head -10 ||
                echo "ip command unavailable"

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

# =========================================================
# RESET COMMAND
# =========================================================

cat > "$PREFIX/bin/termuxv2-reset" <<'EOF'
#!/data/data/com.termux/files/usr/bin/bash

CYAN='\033[1;36m'
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
RESET='\033[0m'

echo
echo -e "${YELLOW}[*] Menghapus termuxV2...${RESET}"

# Hapus terminal
rm -rf "$HOME/.termuxv2"

# Hapus autostart dari bashrc
if [ -f "$HOME/.bashrc" ]; then

    sed -i '/# TERMUXV2_START/,/# TERMUXV2_END/d' \
        "$HOME/.bashrc"

fi

echo
echo -e "${GREEN}✓ termuxV2 berhasil di-reset.${RESET}"
echo -e "${GREEN}✓ Tampilan Termux dikembalikan ke awal.${RESET}"

echo
echo -e "${CYAN}Jalankan:${RESET}"
echo
echo "source ~/.bashrc"
echo
EOF

chmod +x "$PREFIX/bin/termuxv2-reset"

# =========================================================
# BASHRC AUTOSTART
# =========================================================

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

# =========================================================
# FINISH
# =========================================================

echo
echo -e "${GREEN}╔════════════════════════════════════════════╗${RESET}"
echo -e "${GREEN}║       termuxV2 berhasil dipasang ✓        ║${RESET}"
echo -e "${GREEN}╚════════════════════════════════════════════╝${RESET}"
echo

echo -e "${WHITE}Fitur:${RESET}"
echo -e "${GREEN}✓ DIN Terminal V2${RESET}"
echo -e "${GREEN}✓ System Information${RESET}"
echo -e "${GREEN}✓ Battery Percentage${RESET}"
echo -e "${GREEN}✓ Charging Status${RESET}"
echo -e "${GREEN}✓ Storage Information${RESET}"
echo -e "${GREEN}✓ Network Information${RESET}"
echo -e "${GREEN}✓ Refresh${RESET}"
echo -e "${GREEN}✓ Reset ke Termux awal${RESET}"

echo
echo -e "${WHITE}Jalankan sekarang:${RESET}"
echo
echo -e "${CYAN}source ~/.bashrc${RESET}"
echo
echo -e "${WHITE}Untuk reset:${RESET}"
echo
echo -e "${RED}termuxv2-reset${RESET}"
echo
