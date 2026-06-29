#!/usr/bin/env bash

###############################################################################
#
# xref.sh
#
# Cria um banco de referências cruzadas das funções
#
# Version 2.0
#
###############################################################################

module_xref() {

info "Construindo banco de referências..."

OUT="$OUTPUT_DIR/xref.txt"

TAGS="$OUTPUT_DIR/tags"

if [ ! -f "$TAGS" ]
then

    info "Gerando banco de tags..."

    build_tags

fi

> "$OUT"

awk -F'\t' '

{

name=$1

file=$2

kind=$4

if(kind ~ /^f/ || kind ~ /^p/)

print name "|" file

}

' "$TAGS" |

sort |

uniq > "$TMP_DIR/xref.list"

##############################################

while IFS="|" read FUNC FILE
do

echo "==================================================" >> "$OUT"

echo "$FUNC" >> "$OUT"

echo "==================================================" >> "$OUT"

echo >> "$OUT"

echo "Definição:" >> "$OUT"

echo "    $FILE" >> "$OUT"

echo >> "$OUT"

echo "Chamadas:" >> "$OUT"

rg \
-n \
-w \
"$FUNC" \
"$REPO" \
2>/dev/null |

grep -v "$FILE" |

head -100 >> "$OUT" || true

echo

echo >> "$OUT"

done < "$TMP_DIR/xref.list"

success "xref.txt criado."

}
