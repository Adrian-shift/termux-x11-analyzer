#!/usr/bin/env bash

###############################################################################
#
# callgraph.sh
#
###############################################################################

module_callgraph() {

info "Construindo grafo de chamadas..."

OUT="$OUTPUT_DIR/$CALLGRAPH_FILE"

FUNCS="$OUTPUT_DIR/functions.txt"

> "$OUT"

while read FUNC
do

[ -z "$FUNC" ] && continue

echo "==================================================" >> "$OUT"

echo "$FUNC()" >> "$OUT"

echo "==================================================" >> "$OUT"

echo >> "$OUT"

MATCHES=$(rg \
-n \
-w \
"$FUNC" \
"$REPO" \
2>/dev/null |

head -30)

if [ -n "$MATCHES" ]
then

echo "$MATCHES" >> "$OUT"

fi

echo >> "$OUT"

done < "$FUNCS"

success "callgraph.md criado."

}
