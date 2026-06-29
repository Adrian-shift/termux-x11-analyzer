#!/usr/bin/env bash

###############################################################################
#
# report.sh
#
# Gera o relatório principal da análise
#
###############################################################################

module_report() {

info "Gerando relatório principal..."

REPORT="$OUTPUT_DIR/$REPORT_FILE"

{

md_h1 "Termux:X11 Analyzer"

echo "Versão: $VERSION"

echo

echo "Data: $(timestamp)"

echo

echo "---"

echo

md_h2 "Resumo"

echo

printf "| Item | Valor |\n"
printf "|------|------:|\n"

printf "| Arquivos catalogados | %s |\n" \
"$(count_lines "$OUTPUT_DIR/$FILES_FILE")"

printf "| Includes encontrados | %s |\n" \
"$(count_lines "$OUTPUT_DIR/$INCLUDES_FILE")"

echo

md_h2 "Símbolos"

echo

for GROUP in \
CORE \
RANDR \
JNI \
ANDROID \
FRAMEBUFFER \
OPENGL
do

echo

echo "### $GROUP"

echo

printf "| Símbolo | Ocorrências |\n"

printf "|----------|-----------:|\n"

DIR="$SEARCH_DIR/$GROUP"

if [ -d "$DIR" ]
then

for file in "$DIR"/*.txt
do

[ -f "$file" ] || continue

NAME=$(basename "$file" .txt)

COUNT=$(wc -l < "$file")

printf "| %s | %s |\n" "$NAME" "$COUNT"

done

fi

done

echo

md_h2 "Arquivos produzidos"

echo

find "$OUTPUT_DIR" -type f | sort

} > "$REPORT"

success "report.md criado."

}
