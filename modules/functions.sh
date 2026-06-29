#!/usr/bin/env bash

###############################################################################
#
# functions.sh
#
# Descobre todas as funções do projeto
#
###############################################################################

module_functions() {

info "Indexando funções..."

OUT="$OUTPUT_DIR/functions.txt"

TMP="$TMP_DIR/functions.tmp"

> "$TMP"

##############################################

for ext in "${SOURCE_EXTENSIONS[@]}"
do

find "$REPO" \
-type f \
-name "*.${ext}"

done |

while read FILE
do

rg \
-n \
'^[a-zA-Z_][a-zA-Z0-9_ \*]*\([^\)]*\)[[:space:]]*\{' \
"$FILE" \
2>/dev/null

done > "$TMP"

##############################################

awk -F':' '

{

line=$3

gsub(/\(.*/,"",line)

gsub(/^ */,"",line)

print line

}

' "$TMP" |

sort |

uniq > "$OUT"

TOTAL=$(wc -l < "$OUT")

success "$TOTAL funções encontradas."

}
