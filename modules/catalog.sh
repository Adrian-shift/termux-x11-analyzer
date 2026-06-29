#!/usr/bin/env bash

###############################################################################
#
# modules/catalog.sh
#
###############################################################################

module_catalog() {

info "Catalogando arquivos..."

OUT="$OUTPUT_DIR/$FILES_FILE"

> "$OUT"

for ext in "${SOURCE_EXTENSIONS[@]}"
do

find "$REPO" \
-type f \
-name "*.${ext}" \
| sort \
>> "$OUT"

done

TOTAL=$(wc -l < "$OUT")

{

echo
echo
echo "====================================="
echo "TOTAL"
echo "====================================="
echo
echo "$TOTAL"

} >> "$OUT"

success "files.txt criado."

}
