#!/bin/sh
# Cadena de integridad del registro LSB. Los hashes se calculan, nunca se escriben a mano.
#   sh audit/chain.sh gen      genera audit/CHAIN.tsv
#   sh audit/chain.sh verify   recalcula y compara
set -e
cd "$(dirname "$0")/.."
ORDER=audit/ORDER.txt
CHAIN=audit/CHAIN.tsv
GENESIS=0000000000000000000000000000000000000000000000000000000000000000

compute() {
  prev=$GENESIS
  seq=0
  while IFS= read -r path; do
    [ -z "$path" ] && continue
    seq=$((seq + 1))
    if [ ! -f "$path" ]; then
      echo "FALTA: $path" >&2
      exit 1
    fi
    fh=$(sha256sum "$path" | cut -d' ' -f1)
    eh=$(printf '%s%s' "$prev" "$fh" | sha256sum | cut -d' ' -f1)
    printf '%s\t%s\t%s\t%s\n' "$seq" "$fh" "$eh" "$path"
    prev=$eh
  done < "$ORDER"
}

case "$1" in
  gen)
    compute > "$CHAIN"
    echo "Cadena escrita: $CHAIN ($(wc -l < "$CHAIN") eslabones)"
    ;;
  verify)
    compute > "$CHAIN.check"
    if diff -q "$CHAIN.check" "$CHAIN" > /dev/null; then
      echo "CADENA OK"
      rm -f "$CHAIN.check"
    else
      echo "CADENA NO COINCIDE: algún archivo cambió"
      diff "$CHAIN.check" "$CHAIN" || true
      exit 1
    fi
    ;;
  *)
    echo "uso: sh audit/chain.sh gen|verify" >&2
    exit 1
    ;;
esac
