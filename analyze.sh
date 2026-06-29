#!/usr/bin/env bash

###############################################################################
#
# Termux:X11 Analyzer
#
# analyze.sh
#
# Version : 2.0
#
###############################################################################

set -e

##############################################
# Diretório raiz
##############################################

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

##############################################
# Carrega configurações
##############################################

source "$ROOT_DIR/config.sh"

##############################################
# Biblioteca
##############################################

source "$ROOT_DIR/modules/utils.sh"

##############################################
# Uso
##############################################

usage() {

cat <<EOF

Uso:

./analyze.sh <repositorio>

./analyze.sh <repositorio> tree
./analyze.sh <repositorio> catalog
./analyze.sh <repositorio> symbols
./analyze.sh <repositorio> includes
./analyze.sh <repositorio> report
./analyze.sh <repositorio> roadmap
./analyze.sh <repositorio> callgraph
./analyze.sh <repositorio> randr
./analyze.sh <repositorio> jni
./analyze.sh <repositorio> display
./analyze.sh <repositorio> framebuffer
./analyze.sh <repositorio> android
./analyze.sh <repositorio> java
./analyze.sh <repositorio> architecture

EOF

exit 1

}

##############################################
# Executar módulo
##############################################

run_module() {

MODULE="$1"

FILE="$ROOT_DIR/modules/${MODULE}.sh"

if [ ! -f "$FILE" ]
then

    warn "Módulo inexistente: $MODULE"

    return

fi

info "Executando módulo: $MODULE"

source "$FILE"

MODULE_FUNCTION="module_${MODULE}"

if declare -f "$MODULE_FUNCTION" >/dev/null
then

    timer_start

    "$MODULE_FUNCTION"

    ELAPSED=$(timer_stop)

    success "$MODULE finalizado (${ELAPSED}s)"

else

    warn "Função $MODULE_FUNCTION não encontrada."

fi

}

##############################################
# Execução completa
##############################################

run_all() {

for module in "${MODULES[@]}"
do

    run_module "$module"

done

}

##############################################
# Main
##############################################

main() {

print_banner

if [ $# -lt 1 ]
then

    usage

fi

REPO="$1"

check_dependencies

check_repo

prepare_output

clean_output

##############################################

if [ $# -eq 2 ]
then

    run_module "$2"

    finish_message

    exit 0

fi

##############################################

run_all

finish_message

}

##############################################

main "$@"
