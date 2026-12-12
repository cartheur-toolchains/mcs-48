#!/bin/sh
# Confirm that native asm48 output loads and reaches its reset-vector target
# under the native µCsim MCS-48 simulator.
set -eu

project_root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
simulator=${UCSIM_I8048:-ucsim_i8048}
output_dir=$(mktemp -d)
trap 'rm -rf "$output_dir"' EXIT HUP INT TERM

command -v "$simulator" >/dev/null 2>&1 || {
  echo "missing $simulator; see docs/BUILD.md" >&2
  exit 127
}

"$project_root/scripts/build-asm48.sh"
"$project_root/toolchains/asm48/asm48" -f hex -o "$output_dir/port2-blink.hex" \
  "$project_root/tests/asm48/port2-blink.asm"

result=$("$simulator" -q -e 'break 0x0007' -e run -e quit "$output_dir/port2-blink.hex")
printf '%s\n' "$result"
printf '%s\n' "$result" | grep -F 'Stop at 0x000007: (104) Breakpoint' >/dev/null
