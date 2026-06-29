#!/usr/bin/env bash

###############################################################################
#
# modules/symbols.sh
#
###############################################################################

module_symbols() {

info "Pesquisando símbolos..."

mkdir -p "$SEARCH_DIR"

search_group() {

GROUP_NAME="$1"

shift

mkdir -p "$SEARCH_DIR/$GROUP_NAME"

for symbol in "$@"
do

OUT="$SEARCH_DIR/$GROUP_NAME/${symbol}.txt"

rg \
-n \
-S \
"$symbol" \
"$REPO" \
> "$OUT" \
|| true

done

}

search_group CORE "${CORE_SYMBOLS[@]}"

search_group RANDR "${RANDR_SYMBOLS[@]}"

search_group JNI "${JNI_SYMBOLS[@]}"

search_group ANDROID "${ANDROID_SYMBOLS[@]}"

search_group FRAMEBUFFER "${FRAMEBUFFER_SYMBOLS[@]}"

search_group OPENGL "${GL_SYMBOLS[@]}"

success "Pesquisa de símbolos concluída."

}
