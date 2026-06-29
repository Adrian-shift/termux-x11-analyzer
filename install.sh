#!/usr/bin/env bash

###############################################################################
#
# Termux:X11 Analyzer
#
# install.sh
#
# Version : 2.0
#
###############################################################################

set -e

##############################################
# Cores
##############################################

RED="\033[31m"
GREEN="\033[32m"
YELLOW="\033[33m"
BLUE="\033[34m"
RESET="\033[0m"

##############################################

banner() {

cat <<EOF

====================================================
          TERMUX:X11 ANALYZER INSTALLER
                    Version 2.0
====================================================

EOF

}

##############################################

info() {

echo -e "${BLUE}[*]${RESET} $1"

}

##############################################

success() {

echo -e "${GREEN}[OK]${RESET} $1"

}

##############################################

warning() {

echo -e "${YELLOW}[WARN]${RESET} $1"

}

##############################################

fatal() {

echo -e "${RED}[ERRO]${RESET} $1"

exit 1

}

##############################################

detect_system() {

if command -v pkg >/dev/null 2>&1
then
    DISTRO="termux"
    return
fi

if [ -f /etc/os-release ]
then

    . /etc/os-release

    case "$ID" in

        ubuntu)

            DISTRO="ubuntu"

            ;;

        debian)

            DISTRO="debian"

            ;;

        arch)

            DISTRO="arch"

            ;;

        manjaro)

            DISTRO="arch"

            ;;

        fedora)

            DISTRO="fedora"

            ;;

        *)

            DISTRO="unknown"

            ;;

    esac

else

    DISTRO="unknown"

fi

}

##############################################

install_termux() {

pkg update -y

pkg upgrade -y

pkg install -y \
tree \
ripgrep \
universal-ctags \
findutils \
gawk \
sed \
grep \
coreutils

}

##############################################

install_debian() {

sudo apt update

sudo apt install -y \
tree \
ripgrep \
universal-ctags \
findutils \
gawk \
sed \
grep \
coreutils

}

##############################################

install_arch() {

sudo pacman -Sy --noconfirm \
tree \
ripgrep \
ctags \
findutils \
gawk \
sed \
grep \
coreutils

}

##############################################

install_fedora() {

sudo dnf install -y \
tree \
ripgrep \
ctags \
findutils \
gawk \
sed \
grep \
coreutils

}

##############################################

verify_commands() {

COMMANDS=(

tree
rg
ctags
find
awk
sed
grep
sort
uniq

)

echo

info "Verificando ferramentas..."

echo

FAILED=0

for cmd in "${COMMANDS[@]}"
do

    if command -v "$cmd" >/dev/null
    then

        printf "%-20s OK\n" "$cmd"

    else

        printf "%-20s FALTANDO\n" "$cmd"

        FAILED=1

    fi

done

echo

if [ "$FAILED" -eq 1 ]
then

    fatal "Existem dependências ausentes."

fi

}

##############################################

create_structure() {

info "Criando estrutura..."

mkdir -p output

mkdir -p output/search

mkdir -p output/reports

mkdir -p output/graphs

mkdir -p output/tmp

mkdir -p modules

mkdir -p docs

success "Estrutura criada."

}

##############################################

create_report() {

REPORT="output/install-report.txt"

{

echo "Termux:X11 Analyzer"

echo

echo "Versão: 2.0"

echo

echo "Sistema: $DISTRO"

echo

echo "Data: $(date)"

echo

echo "Ferramentas instaladas:"

command -v tree

command -v rg

command -v ctags

command -v grep

command -v find

command -v awk

command -v sed

} > "$REPORT"

success "Relatório salvo em $REPORT"

}

##############################################

main() {

banner

detect_system

echo

info "Sistema detectado: $DISTRO"

echo

case "$DISTRO" in

termux)

install_termux

;;

ubuntu)

install_debian

;;

debian)

install_debian

;;

arch)

install_arch

;;

fedora)

install_fedora

;;

*)

fatal "Sistema operacional não suportado."

;;

esac

echo

verify_commands

echo

create_structure

echo

create_report

echo

success "Instalação concluída."

echo

echo "Agora execute:"

echo

echo "./analyze.sh /caminho/do/repositorio"

echo

}

##############################################

main

###############################################################################
