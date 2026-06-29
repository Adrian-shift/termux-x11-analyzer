#!/usr/bin/env bash

###############################################################################
# Termux:X11 Analyzer
# install.sh
#
# Instala todas as dependências necessárias
###############################################################################

set -e

echo
echo "======================================="
echo " Termux:X11 Analyzer Installer"
echo "======================================="
echo

PACKAGES=(
    git
    tree
    ripgrep
    universal-ctags
    findutils
    grep
    sed
    gawk
    coreutils
)

echo "[+] Atualizando lista de pacotes..."
sudo apt update

echo
echo "[+] Instalando dependências..."

for pkg in "${PACKAGES[@]}"; do
    echo " -> $pkg"
    sudo apt install -y "$pkg"
done

echo
echo "[+] Verificando instalação..."

echo -n "tree: "
tree --version | head -n1

echo -n "grep: "
grep --version | head -n1

echo -n "rg: "
rg --version | head -n1

echo -n "ctags: "
ctags --version | head -n2

echo
echo "======================================="
echo " Instalação concluída!"
echo "======================================="
echo
echo "Agora execute:"
echo
echo "chmod +x analyze.sh"
echo "./analyze.sh /caminho/do/repositorio"
echo
