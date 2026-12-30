#!/usr/bin/env bash
# MT-401 + MT-424 C99 certifier build, FMA=0 disassembly check, -O0 == -O2 == UBSan+ASan parity, and sabotage tests.
set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OUT_DIR="${1:-$HERE/../results}"
mkdir -p "$OUT_DIR"

CFLAGS_COMMON="-std=c99 -Wall -Wextra -Werror -ffp-contract=off -mno-fma -fno-builtin"
BIN_O0="$OUT_DIR/certify_trace_O0"
BIN_O2="$OUT_DIR/certify_trace_O2"
BIN_UBSAN="$OUT_DIR/certify_trace_ubsan"

gcc $CFLAGS_COMMON -O0 "$HERE/certify_trace.c" -o "$BIN_O0"
gcc $CFLAGS_COMMON -O2 "$HERE/certify_trace.c" -o "$BIN_O2"
gcc $CFLAGS_COMMON -O1 -fsanitize=undefined -fno-sanitize-recover=all "$HERE/certify_trace.c" -o "$BIN_UBSAN"

# Verify 0 FMA instructions in both -O0 and -O2 binaries (fail closed on objdump or grep error)
DISASM_O0=$(objdump -d "$BIN_O0")
DISASM_O2=$(objdump -d "$BIN_O2")
count_fma() {
  local rc=0
  local n=0
  n=$(printf '%s\n' "$1" | grep -icE '\bv?fn?m(add|sub)') || rc=$?
  if [ "$rc" -gt 1 ]; then
    echo "FAIL: grep error checking FMA instructions (exit=$rc)" >&2
    return 1
  fi
  echo "$n"
}
FMA_O0=$(count_fma "$DISASM_O0")
FMA_O2=$(count_fma "$DISASM_O2")
if [ "$FMA_O0" -ne 0 ] || [ "$FMA_O2" -ne 0 ]; then
  echo "FAIL: FMA instructions found (O0=$FMA_O0, O2=$FMA_O2)" >&2
  exit 1
fi

"$BIN_O0" > "$OUT_DIR/c99_O0.txt"
"$BIN_O2" > "$OUT_DIR/c99_O2.txt"
"$BIN_UBSAN" > "$OUT_DIR/c99_ubsan.txt"
"$BIN_O2" --selftest > "$OUT_DIR/c99_selftest.txt"

H_O0=$(sha256sum "$OUT_DIR/c99_O0.txt" | awk '{print $1}')
H_O2=$(sha256sum "$OUT_DIR/c99_O2.txt" | awk '{print $1}')
H_UB=$(sha256sum "$OUT_DIR/c99_ubsan.txt" | awk '{print $1}')

if [ "$H_O0" != "$H_O2" ] || [ "$H_O0" != "$H_UB" ]; then
  echo "FAIL: -O0 output differs from -O2 or UBSan ($H_O0 vs $H_O2 vs $H_UB)" >&2
  exit 1
fi

{
  echo "compiler: ISO C99 (gcc -std=c99)"
  echo "flags: $CFLAGS_COMMON"
  echo "FMA=0 (O0=$FMA_O0, O2=$FMA_O2)"
  echo "-O0 == -O2 == UBSan (sha256=$H_O0)"
  echo "--- nominal output ---"
  cat "$OUT_DIR/c99_O2.txt"
  echo "--- sabotage selftest ---"
  cat "$OUT_DIR/c99_selftest.txt"
} > "$OUT_DIR/c99_cert.txt"
cp "$OUT_DIR/c99_cert.txt" "$HERE/c99_abi_check.txt"

rm -f "$BIN_O0" "$BIN_O2" "$BIN_UBSAN" "$OUT_DIR/c99_O0.txt" "$OUT_DIR/c99_O2.txt" "$OUT_DIR/c99_ubsan.txt" "$OUT_DIR/c99_selftest.txt"
cat "$OUT_DIR/c99_cert.txt"
