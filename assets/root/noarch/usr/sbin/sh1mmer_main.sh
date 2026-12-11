#!/bin/bash
set -eE
trap handle_error ERR
payloads_dir="/root/noarch/payloads"
red="\e[0;31m"; green="\e[0;32m"; yellow="\e[0;33m"; blue="\e[0;34m"; purple="\e[0;35m"; cyan="\e[1;36m"
bold="\e[1m"; boldred="\e[1;31m"; boldgreen="\e[1;32m"; boldyellow="\e[1;33m"; boldblue="\e[1;34m"; boldpurple="\e[1;35m"
reset="\e[0m"

handle_error() {
    echo -e "${boldred}Error: command failed.${reset}"
    show_menu
}

run_payload() {
    script_path="$payloads_dir/$1"
    bash "$script_path"
}

show_menu() {
    clear
    echo -e "${cyan}${bold}"
    printf '\033[31m'
    cat << 'EOF'
 ██████    ██░ ██  ▒██   ██▒  ███▄ ▄███▓  ███▄ ▄███▓  ██████    ██▀███  
▒██    ▒  ▓██░ ██▒ ▒▒ █ █ ▒░ ▓██▒▀█▀ ██▒ ▓██▒▀█▀ ██▒ ▒██    █▒  ▓██ ▒ ██▒
░ ▓██▄    ▒██▀▀██░ ░░  █   ░ ▓██    ▓██░ ▓██    ▓██░ ░ ▄███▒    ▓██ ░▄█ ▒
  ▒   ██▒ ░▓█ ░██   ░ █ █ ▒  ▒██    ▒██  ▒██    ▒██    ▀▀▀██▒   ▒██▀▀█▄  
▒██████▒▒ ░▓█▒░██▓ ▒██▒ ▒██▒ ▒██▒   ░██▒ ▒██▒   ░██▒ ▒██████▒▒  ░██▓ ▒██▒
▒ ▒▓▒ ▒ ░  ▒ ░░▒░▒ ▒▒ ░ ░▓ ░ ░ ▒░   ░  ░ ░ ▒░   ░  ░ ▒ ▒▓▒ ▒ ░  ░ ▒▓ ░▒▓░
░ ░▒  ░ ░  ▒ ░▒░ ░ ░░   ░▒ ░ ░  ░      ░ ░  ░      ░ ░ ░▒  ░ ░    ░▒ ░ ▒░
░  ░  ░    ░  ░░ ░  ░    ░   ░      ░    ░      ░    ░  ░  ░      ░░   ░ 
      ░    ░  ░  ░  ░    ░          ░           ░          ░       ░     
EOF
    printf '\033[0m'
    echo -e "${bold}[1]${reset} quicksilver"
    echo -e "${bold}[2]${reset} pivot_root"
    echo -e "${bold}[3]${reset} UNRELEASED: shimboot alpine utils"
    echo -e "${bold}[4]${reset} credits"
    echo -e "${bold}[5]${reset} skip 5 minute dev mode wait"
    echo -e "${bold}[6]${reset} enable usbandaltfw"
    echo -e "${bold}[7]${reset} set gbb flags"
    echo -e "${bold}[8]${reset} disable wp"
    echo -e "${bold}[9]${reset} daub"
    echo -e "${bold}[a]${reset} Wipe stateful"
    echo -e "${bold}[b]${reset} bash"
    echo -e "${bold}[c]${reset} chromekiller"
    echo -e "${bold}[d]${reset} reset kernver"
    echo -e "${bold}[r]${reset} reboot"
    echo -e "${bold}[p]${reset} protowrite"
    echo -e "${bold}[q]${reset} Quit\n"
}
while true; do
    show_menu
    read -rp "Select an option: " choice
    case "$choice" in
        1) run_payload "quicksilver.sh" ;;
        2) run_payload "xpivot_root.sh" ;;
        3) run_payload "shimboot.sh" ;;
        4) run_payload "credits.sh" ;;
        5) run_payload "touchdevmode.sh" ;;
        6) run_payload "usbandaltfw.sh" ;;
        7) run_payload "setgbb.sh" ;;
        8) run_payload "disablewp.sh" ;;
        9) run_payload "daub.sh" ;;
        a|A) run_payload "wipestate.sh" ;;
        b|B) clear && exec bash ;;
        c|C) run_payload "chromekiller.sh" ;;
        d|D) run_payload "resetkernver.sh" ;;
        r|R) reboot ;;
        p|P) run_payload "protowrite.sh" ;;
        q|Q) clear && exit ;;
        *) echo -e "${red}Invalid option.${reset}" && sleep 1 ;;
    esac
done
