# Debian/Linux build receipt

## Host dependencies

Install the standard Debian build tools:

```sh
sudo apt install build-essential flex bison git
```

## Native assembler

The pinned `toolchains/asm48` source dependency builds two native executables:

- `asm48` — MCS-48 assembler
- `8039dasm` — MCS-48 disassembler

Build them from the repository root:

```sh
./scripts/build-asm48.sh
```

The toolchain was first verified on 2026-12-12 at source commit
`32df03d99617eddbc891aafe19ac7191c4f9744b`. GCC emits non-fatal warnings in
the historical lexer and disassembler; the build exits successfully. Neither
DOS, DOSBox, Wine, nor CP/M is used.

Run the native assembler smoke test with:

```sh
./scripts/test-asm48.sh
```

## Firmware acceptance

For each ROM candidate, retain the source, assembler command, generated binary
and Intel HEX, SHA-256, disassembly review, and programmer read-back hash.
Until a native Linux simulator is selected, hardware execution remains the
final validation step after assembler/disassembler checks.
