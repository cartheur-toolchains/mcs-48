# MCS-48 toolchain

Reproducible build and validation support for Intel MCS-48 family firmware
(8048/8049/8039 and related devices).

## Scope

This repository will hold:

- assembly source, test cases, and expected binaries;
- scripts that reproduce builds and compare independent assembler output;
- simulator inputs and captured validation results; and
- ROM release manifests, checksums, and programmer read-back records.

Hardware-specific bring-up logs remain in their owning hardware repositories.

## Debian/Linux toolchain

This repository deliberately does not depend on DOS, DOSBox, Wine, or CP/M.
The primary assembler is the native Linux build of
[daveho/asm48](https://github.com/daveho/asm48), retained as a pinned source
dependency under `toolchains/asm48/`. It builds with GCC, GNU Make, Flex, and
Bison.

Build it with:

```sh
./scripts/build-asm48.sh
```

The wrapper explicitly clears Make's inherited `DEBUG` setting, so a host
environment cannot accidentally turn a word such as `release` into a GCC input
file.

The native MCS-48 simulator is µCsim's `ucsim_i8048`; installation and the
automated reset-path check are documented in [docs/BUILD.md](docs/BUILD.md).

The original DOS/CP-M archive collection remains historical reference material
in Petster and is not copied here; it is excluded from the executable
toolchain.

The first firmware acceptance rule is: assemble the same source with two
independent MCS-48 assemblers, compare their binary output byte-for-byte, then
exercise the reset path in a native Linux simulator before programming physical
EPROMs.
