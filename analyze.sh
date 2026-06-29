#!/usr/bin/env bash

###############################################################################
#
# Termux:X11 Analyzer
#
# Version : 0.1
#
###############################################################################

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

source "$SCRIPT_DIR/config.sh"

##############################################

print_banner() {

cat << EOF

==============================================
        TERMUX:X11 ANALYZER v0.1
==============================================

EOF

}

##############################################

usage() {

echo

echo "Uso:"

echo "  ./analyze.sh <repositorio>"

echo "  ./analyze.sh <repositorio> builtin"

echo "  ./analyze.sh <repositorio> RandR"

echo "  ./analyze.sh <repositorio> roadmap"

exit 1

}

##############################################

check_dependencies() {

COMMANDS=(
tree
rg
grep
find
ctags
awk
sed
sort
uniq
)

echo "[*] Verificando dependências..."

for cmd in "${COMMANDS[@]}"
do

    if ! command -v "$cmd" >/dev/null
    then
        echo
        echo "Dependência ausente:"
        echo "$cmd"
        echo
        echo "Execute ./install.sh"
        exit 1
    fi

done

}

##############################################

check_repo() {

if [ ! -d "$REPO" ]
then

    echo

    echo "Repositório inexistente."

    exit 1

fi

}

##############################################

prepare_output() {

mkdir -p "$OUTPUT_DIR"

rm -f "$OUTPUT_DIR"/*

}

##############################################

build_tree() {

echo "[+] Gerando árvore..."

tree "$REPO" > "$OUTPUT_DIR/$TREE_FILE"

}

##############################################

catalog_files() {

echo "[+] Catalogando arquivos..."

find "$REPO" \
-type f \
\( \
-name "*.c" \
-o -name "*.cpp" \
-o -name "*.cc" \
-o -name "*.h" \
-o -name "*.hpp" \
-o -name "*.java" \
-o -name "*.kt" \
-o -name "*.xml" \
-o -name "*.gradle" \
-o -name "*.mk" \
\) \
> "$OUTPUT_DIR/$FILES_FILE"

}

##############################################

index_functions() {

echo "[+] Indexando funções..."

ctags \
-R \
-f "$OUTPUT_DIR/tags" \
"$REPO" >/dev/null 2>&1 || true

}

##############################################

search_symbols() {

echo "[+] Procurando símbolos..."

mkdir -p "$OUTPUT_DIR/search"

for symbol in "${CORE_SYMBOLS[@]}"
do

    rg \
    -n \
    -S \
    "$symbol" \
    "$REPO" \
    > "$OUTPUT_DIR/search/${symbol}.txt" \
    || true

done

}

##############################################

generate_includes() {

echo "[+] Procurando includes..."

rg \
'^#include' \
"$REPO" \
> "$OUTPUT_DIR/$INCLUDES_FILE" \
|| true

}

##############################################

generate_report() {

echo "[+] Gerando relatório..."

{

echo "# Termux:X11 Analyzer"

echo

echo "Data: $(date)"

echo

echo "Arquivos encontrados:"

wc -l "$OUTPUT_DIR/$FILES_FILE"

echo

echo "Símbolos pesquisados:"

for s in "${CORE_SYMBOLS[@]}"
do

COUNT=$(wc -l < "$OUTPUT_DIR/search/${s}.txt")

printf "%-25s %s\n" "$s" "$COUNT"

done

} > "$OUTPUT_DIR/$REPORT_FILE"

}

##############################################

generate_roadmap() {

echo "[+] Gerando roadmap..."

{

echo "# SECOND MONITOR ROADMAP"

echo

for s in "${SECOND_MONITOR_SYMBOLS[@]}"
do

echo

echo "================================"

echo "$s"

echo "================================"

head -20 "$OUTPUT_DIR/search/${s}.txt" 2>/dev/null

done

} > "$OUTPUT_DIR/$ROADMAP_FILE"

}

##############################################

quick_search() {

TERM="$1"

echo

echo "================================"

echo "$TERM"

echo "================================"

echo

rg \
-n \
-S \
"$TERM" \
"$REPO"

exit 0

}

##############################################

##############################################

print_banner

if [ $# -lt 1 ]
then
usage
fi

REPO="$1"

check_dependencies

check_repo

##############################################

if [ $# -eq 2 ]
then

ARG="$2"

if [ "$ARG" = "roadmap" ]
then

prepare_output

build_tree

catalog_files

index_functions

search_symbols

generate_includes

generate_report

generate_roadmap

echo

echo "Roadmap criado."

exit 0

else

quick_search "$ARG"

fi

fi

##############################################

prepare_output

build_tree

catalog_files

index_functions

search_symbols

generate_includes

generate_report

generate_roadmap

##############################################

echo

echo "================================"

echo "ANÁLISE CONCLUÍDA"

echo "================================"

echo

echo "Arquivos gerados em:"

echo

echo "$OUTPUT_DIR"

echo

ls "$OUTPUT_DIR"

echo
