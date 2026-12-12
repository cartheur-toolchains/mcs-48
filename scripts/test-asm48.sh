#!/bin/sh
# Assemble a small known-good source using the native pinned toolchain.
set -eu

project_root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
output_dir=$(mktemp -d)
trap 'rm -rf "$output_dir"' EXIT HUP INT TERM

"$project_root/scripts/build-asm48.sh"
"$project_root/toolchains/asm48/asm48" -f bin -o "$output_dir/port2-blink.bin" \
  "$project_root/tests/asm48/port2-blink.asm"

test "$(wc -c < "$output_dir/port2-blink.bin")" -eq 27
sha256sum "$output_dir/port2-blink.bin"
