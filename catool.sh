#!/data/data/com.termux/files/usr/bin/bash

RED="\033[1;31m"
GREEN="\033[1;32m"
CYAN="\033[1;36m"
YELLOW="\033[1;33m"
RESET="\033[0m"

clear
echo -e "${CYAN}"
cat << "BANNER"
   ____      _               _                      
  / ___|_  _| |__   ___ _ __ / \   _ __ ___   ___ __ _ 
 | |   \ \/ / '_ \ / _ \ '__/ _ \ | '_ ` _ \ / __/ _` |
 | |___ >  <| |_) |  __/ | / ___ \| | | | | | (_| (_| |
  \____/_/\_\_.__/ \___|_|/_/   \_\_| |_| |_|\___\__,_|
BANNER
echo -e "${YELLOW}                  >> nick: CyberAmca <<${RESET}"
echo ""
echo -ne "${GREEN}tum her sey indirilsin mi? [Y/N]: ${RESET}"
read -r secim

case "$secim" in
  [Yy])
    echo -e "${CYAN}[*] depolar guncelleniyor...${RESET}"
    pkg update -y && pkg upgrade -y

    echo -e "${CYAN}[*] temel paketler kuruluyor...${RESET}"
    PKGS=(
      python python-pip git curl wget nano vim jq
      openssh clang make cmake zip unzip tar ffmpeg
      nodejs rust golang proot proot-distro tsu
      termux-api root-repo x11-repo tur-repo
    )

    for p in "${PKGS[@]}"; do
      echo -e "${YELLOW}[+] kuruluyor: $p${RESET}"
      pkg install -y "$p" || echo -e "${RED}[!] atlandi: $p${RESET}"
    done

    if command -v pip >/dev/null 2>&1; then
      echo -e "${CYAN}[*] pip guncelleniyor...${RESET}"
      pip install --upgrade pip setuptools wheel
    fi

    echo -e "${GREEN}[OK] islem bitti kanka.${RESET}"
    ;;
  [Nn])
    echo -e "${RED}[!] iptal edildi.${RESET}"
    exit 0
    ;;
  *)
    echo -e "${RED}[!] sadece Y veya N gir.${RESET}"
    exit 1
    ;;
esac
