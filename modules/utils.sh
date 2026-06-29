#!/usr/bin/env bash

###############################################################################
#
# Termux:X11 Analyzer
#
# modules/utils.sh
#
# Biblioteca de funções compartilhadas
#
# Version 2.0
#
###############################################################################

##############################################
# Impressão colorida
##############################################

info() {

    echo -e "${BLUE}[*]${RESET} $1"

}

##############################################

success() {

    echo -e "${GREEN}[OK]${RESET} $1"

}

##############################################

warn() {

    echo -e "${YELLOW}[WARN]${RESET} $1"

}

##############################################

error() {

    echo -e "${RED}[ERRO]${RESET} $1"

}

##############################################

fatal() {

    error "$1"

    exit 1

}

##############################################
# Banner
##############################################

print_banner() {

cat <<EOF

==========================================================
                 $PROJECT_NAME
                    Version $VERSION
==========================================================

EOF

}

##############################################
# Data
##############################################

timestamp() {

date "+%Y-%m-%d %H:%M:%S"

}

##############################################
# Cabeçalhos Markdown
##############################################

md_h1() {

echo "# $1"

echo

}

##############################################

md_h2() {

echo "## $1"

echo

}

##############################################

md_h3() {

echo "### $1"

echo

}

##############################################
# Separador
##############################################

separator() {

printf '=%.0s' {1..70}

echo

}

##############################################
# Verificar comandos
##############################################

check_dependencies() {

info "Verificando dependências..."

for cmd in "${REQUIRED_COMMANDS[@]}"
do

    if ! command -v "$cmd" >/dev/null
    then

        fatal "Dependência ausente: $cmd"

    fi

done

success "Dependências OK"

}

##############################################
# Verificar repositório
##############################################

check_repo() {

if [ ! -d "$REPO" ]
then

    fatal "Repositório inexistente."

fi

}

##############################################
# Preparar diretórios
##############################################

prepare_output() {

mkdir -p "$OUTPUT_DIR"

mkdir -p "$SEARCH_DIR"

mkdir -p "$REPORT_DIR"

mkdir -p "$GRAPH_DIR"

mkdir -p "$TMP_DIR"

}

##############################################
# Limpar saída
##############################################

clean_output() {

find "$OUTPUT_DIR" -type f -delete 2>/dev/null || true

}

##############################################
# Salvar seção
##############################################

append_section() {

FILE="$1"

TITLE="$2"

echo >> "$FILE"

echo "--------------------------------------------------" >> "$FILE"

echo "$TITLE" >> "$FILE"

echo "--------------------------------------------------" >> "$FILE"

echo >> "$FILE"

}

##############################################
# Executar ripgrep
##############################################

run_rg() {

PATTERN="$1"

DEST="$2"

rg "${RG_OPTIONS[@]}" \
"$PATTERN" \
"$REPO" \
> "$DEST" \
|| true

}

##############################################
# Contar linhas
##############################################

count_lines() {

FILE="$1"

if [ -f "$FILE" ]
then

wc -l < "$FILE"

else

echo 0

fi

}

##############################################
# Procurar funções
##############################################

find_functions() {

SYMBOL="$1"

rg \
-n \
"^[a-zA-Z0-9_ \*]+\b${SYMBOL}\b[[:space:]]*\(" \
"$REPO" \
|| true

}

##############################################
# Executar ctags
##############################################

build_tags() {

ctags \
"${CTAGS_OPTIONS[@]}" \
-f "$OUTPUT_DIR/tags" \
"$REPO" \
>/dev/null 2>&1 \
|| true

}

##############################################
# Executar tree
##############################################

build_tree() {

tree "$REPO" > "$OUTPUT_DIR/$TREE_FILE"

}

##############################################
# Listar arquivos
##############################################

catalog_files() {

find "$REPO" -type f > "$OUTPUT_DIR/$FILES_FILE"

}

##############################################
# Includes
##############################################

extract_includes() {

rg '^#include' "$REPO" \
> "$OUTPUT_DIR/$INCLUDES_FILE" \
|| true

}

##############################################
# Estatísticas
##############################################

file_statistics() {

echo

echo "Arquivos analisados:"

count_lines "$OUTPUT_DIR/$FILES_FILE"

echo

echo "Includes encontrados:"

count_lines "$OUTPUT_DIR/$INCLUDES_FILE"

echo

}

##############################################
# Caminho relativo
##############################################

relative_path() {

realpath --relative-to="$REPO" "$1"

}

##############################################
# Arquivo existe
##############################################

require_file() {

if [ ! -f "$1" ]
then

fatal "Arquivo não encontrado: $1"

fi

}

##############################################
# Diretório existe
##############################################

require_directory() {

if [ ! -d "$1" ]
then

fatal "Diretório não encontrado: $1"

fi

}

##############################################
# Cronômetro
##############################################

timer_start() {

START_TIME=$(date +%s)

}

##############################################

timer_stop() {

END_TIME=$(date +%s)

echo $((END_TIME-START_TIME))

}

##############################################
# Mensagem final
##############################################

finish_message() {

echo

separator

success "Análise concluída."

echo

echo "Saída:"

echo

echo "$OUTPUT_DIR"

echo

separator

}
