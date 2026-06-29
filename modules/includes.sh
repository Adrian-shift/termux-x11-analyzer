#!/usr/bin/env bash

###############################################################################
#
# modules/includes.sh
#
###############################################################################

module_includes() {

info "Extraindo includes..."

OUT="$OUTPUT_DIR/$INCLUDES_FILE"

rg \
'^#include' \
"$REPO" \
> "$OUT" \
|| true

TOTAL=$(wc -l < "$OUT")

echo >> "$OUT"

echo "TOTAL: $TOTAL" >> "$OUT"

success "includes.txt criado."

}
