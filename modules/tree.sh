#!/usr/bin/env bash

###############################################################################
#
# Termux:X11 Analyzer
#
# modules/tree.sh
#
# Gera a árvore completa do projeto
#
# Version 2.0
#
###############################################################################

module_tree() {

info "Gerando árvore do projeto..."

OUTFILE="$OUTPUT_DIR/$TREE_FILE"

tree \
-a \
-I '.git|build|.gradle|.idea|bin|obj|out|target' \
"$REPO" \
> "$OUTFILE"

TOTAL_DIRS=$(tree -d "$REPO" | tail -1 | awk '{print $1}')

TOTAL_FILES=$(find "$REPO" -type f | wc -l)

{

echo
echo
echo "======================================================"
echo "ESTATÍSTICAS"
echo "======================================================"
echo
echo "Diretórios : $TOTAL_DIRS"
echo "Arquivos   : $TOTAL_FILES"

} >> "$OUTFILE"

success "tree.txt criado."

}
