#!/data/data/com.termux/files/usr/bin/bash

# =========================================================
# termuxV2 - DIN Terminal
# =========================================================

set -e

CYAN='\033[1;36m'
BLUE='\033[1;34m'
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
RED='\033[1;31m'
WHITE='\033[1;37m'
GRAY='\033[0;37m'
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
# CREATE TERMINAL
# =========================================================

cat > "$HOME/.termuxv2/terminal.sh" <<'EOF'
#!/data/data/com.termux/files/usr/bin/bash

# =========================================================
# DIN TERMINAL V2
# =========================================================

CYAN='\033[1;36m'
BLUE='\033[1;34m'
GREEN='\033[1;32m'
RED='\033[1;31m'
YELLOW='\033[1;33m'
WHITE='\033[1;37m'
GRAY='\033[0;37m'
RESET='\033[0m'

# =========================================================
# BATTERY INFORMATION
# =========================================================

get_battery() {

    if ! command -v termux-battery-status >/dev/null 2>&1; then

        BATTERY_PERCENT="N/A"
        BATTERY_STATUS="Termux:API unavailable"
        BATTERY_HEALTH="N/A"
        BATTERY_TEMP="N/A"
        BATTERY_SOURCE="N/A"

        return

    fi

    BATTERY_JSON="$(termux-battery-status 2>/dev/null || echo '{}')"

    BATTERY_PERCENT="$(
        echo "$BATTERY_JSON" |
        grep -o '"percentage":[0-9]*' |
        cut -d: -f2 |
        head -1
    )"

    BATTERY_STATUS="$(
        echo "$BATTERY_JSON" |
        grep -o '"status":"[^"]*"' |
        cut -d'"' -f4 |
        head -1
    )"

    BATTERY_HEALTH="$(
        echo "$BATTERY_JSON" |
        grep -o '"health":"[^"]*"' |
        cut -d'"' -f4 |
        head -1
    )"

    BATTERY_TEMP="$(
        echo "$BATTERY_JSON" |
        grep -o '"temperature":[0-9.]*' |
        cut -d: -f2 |
        head -1
    )"

    BATTERY_SOURCE="$(
        echo "$BATTERY_JSON" |
        grep -o '"plugged":"[^"]*"' |
        cut -d'"' -f4 |
        head -1
    )"

    [ -z "$BATTERY_PERCENT" ] && BATTERY_PERCENT="N/A"
    [ -z "$BATTERY_STATUS" ] && BATTERY_STATUS="Unknown"
    [ -z "$BATTERY_HEALTH" ] && BATTERY_HEALTH="Unknown"
    [ -z "$BATTERY_TEMP" ] && BATTERY_TEMP="N/A"
    [ -z "$BATTERY_SOURCE" ] && BATTERY_SOURCE="N/A"

    # =====================================================
    # BATTERY ICON
    # =====================================================

    if [ "$BATTERY_PERCENT" != "N/A" ]; then

        if [ "$BATTERY_PERCENT" -ge 80 ]; then
            BATTERY_ICON="🔋"

        elif [ "$BATTERY_PERCENT" -ge 30 ]; then
            BATTERY_ICON="🔋"

        else
            BATTERY_ICON="🪫"

        fi

    else

        BATTERY_ICON="🔋"

    fi

    # =====================================================
    # CHARGING STATUS
    # =====================================================

    case "$BATTERY_STATUS" in

        Charging)
            CHARGE_STATUS="${GREEN}⚡ Charging${RESET}"
            ;;

        Discharging)
            CHARGE_STATUS="${YELLOW}🔋 Discharging${RESET}"
            ;;

        Full)
            CHARGE_STATUS="${GREEN}🔌 Full${RESET}"
            ;;

        Not\ charging)
            CHARGE_STATUS="${GRAY}● Not Charging${RESET}"
            ;;

        *)
            CHARGE_STATUS="${GRAY}● $BATTERY_STATUS${RESET}"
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

    printf "${BLUE}║${RESET} ${GREEN}Brand       ${RESET}: %-28s ${BLUE}║${RESET}\n" \
        "$(getprop ro.product.brand 2>/dev/null)"

    printf "${BLUE}║${RESET} ${GREEN}Android     ${RESET}: %-28s ${BLUE}║${RESET}\n" \
        "$(getprop ro.build.version.release 2>/dev/null)"

    printf "${BLUE}║${RESET} ${GREEN}Architecture${RESET}: %-27s ${BLUE}║${RESET}\n" \
        "$(uname -m)"

    printf "${BLUE}║${RESET} ${GREEN}Battery     ${RESET}: %-28s ${BLUE}║${RESET}\n" \
        "$BATTERY_ICON $BATTERY_PERCENT%"

    echo -e "${BLUE}║${RESET} ${GREEN}Status      ${RESET}: ${CHARGE_STATUS} ${BLUE}║${RESET}"

    printf "${BLUE}║${RESET} ${GREEN}Health      ${RESET}: %-28s ${BLUE}║${RESET}\n" \
        "$BATTERY_HEALTH"

    printf "${BLUE}║${RESET} ${GREEN}Temperature ${RESET}: %-28s ${BLUE}║${RESET}\n" \
        "${BATTERY_TEMP}°C"

    printf "${BLUE}║${RESET} ${GREEN}Power       ${RESET}: %-28s ${BLUE}║${RESET}\n" \
        "$BATTERY_SOURCE"

    printf "${BLUE}║${RESET} ${GREEN}Time        ${RESET}: %-28s ${BLUE}║${RESET}\n" \
        "$(date '+%H:%M:%S')"

    echo -e "${BLUE}╚══════════════════════════════════════════════╝${RESET}"

}

# =========================================================
# STORAGE INFORMATION
# =========================================================

storage_info() {

    echo
    echo -e "${CYAN}===== STORAGE INFORMATION =====${RESET}"
    echo

    df -h "$HOME"

    echo

}

# =========================================================
# NETWORK INFORMATION
# =========================================================

network_info() {

    echo
    echo -e "${CYAN}===== NETWORK INFORMATION =====${RESET}"
    echo

    echo -e "${GREEN}Network interfaces:${RESET}"

    ip addr 2>/dev/null |
        grep "inet " |
        head -10 ||
        echo "Network information unavailable."

    echo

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
# MENU LOOP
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

            storage_info

            ;;

        3)

            network_info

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
# DONE
# =========================================================

echo

echo -e "${GREEN}╔════════════════════════════════════════════╗${RESET}"
echo -e "${GREEN}║       termuxV2 berhasil dipasang ✓        ║${RESET}"
echo -e "${GREEN}╚════════════════════════════════════════════╝${RESET}"

echo

echo -e "${WHITE}Fitur baterai:${RESET}"
echo -e "${GREEN}✓ Persentase baterai${RESET}"
echo -e "${GREEN}✓ Charging / Discharging${RESET}"
echo -e "${GREEN}✓ Battery health${RESET}"
echo -e "${GREEN}✓ Temperature${RESET}"
echo -e "${GREEN}✓ Power source${RESET}"

echo

echo -e "${WHITE}Jalankan sekarang:${RESET}"

echo

echo -e "${CYAN}source ~/.bashrc${RESET}"

echo
