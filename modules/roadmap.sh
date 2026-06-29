#!/usr/bin/env bash

###############################################################################
#
# roadmap.sh
#
###############################################################################

module_roadmap() {

info "Gerando roadmap..."

ROADMAP="$OUTPUT_DIR/$ROADMAP_FILE"

{

md_h1 "SECOND MONITOR ROADMAP"

echo

echo "Este documento lista os principais pontos de entrada"

echo "encontrados durante a análise."

echo

echo "---"

echo

for GROUP in \
RANDR \
JNI \
ANDROID \
FRAMEBUFFER \
OPENGL
do

echo

md_h2 "$GROUP"

DIR="$SEARCH_DIR/$GROUP"

if [ ! -d "$DIR" ]
then
continue
fi

for file in "$DIR"/*.txt
do

[ -f "$file" ] || continue

SYMBOL=$(basename "$file" .txt)

COUNT=$(wc -l < "$file")

if [ "$COUNT" -eq 0 ]
then
continue
fi

echo

echo "### $SYMBOL"

echo

echo "Ocorrências: $COUNT"

echo

echo "Primeiras referências:"

echo

head -10 "$file"

echo

echo "----------------------------------------"

echo

done

done

} > "$ROADMAP"

success "roadmap.md criado."

}
