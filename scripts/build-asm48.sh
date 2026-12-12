#!/bin/sh
# Build the pinned MCS-48 assembler/disassembler with Debian/Linux tools.
set -eu

project_root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
exec make -C "$project_root/toolchains/asm48" DEBUG=
