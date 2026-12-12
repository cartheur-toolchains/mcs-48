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

## MCS-48 simulator

The Debian `sdcc-ucsim` package supplies only the simulators used by SDCC and
does not provide the MCS-48 executable. Build current upstream µCsim instead.

```sh
sudo apt install -y build-essential bison flex libncurses-dev git
git clone --depth 1 https://github.com/danieldrotos/ucsim.git \
  /home/cartheur/ame/aiventure/aiventure-github/toolchains/ucsim
cd /home/cartheur/ame/aiventure/aiventure-github/toolchains/ucsim
./configure --prefix="$HOME/.local" --enable-i8048-sim=yes
make -j"$(nproc)"
make install
```

The simulator is installed as `$HOME/.local/bin/ucsim_i8048` (its internal
program name is `si8048`). Add that directory to `PATH` if necessary:

```sh
export PATH="$HOME/.local/bin:$PATH"
```

Verify the install and run the repository reset-path test:

```sh
ucsim_i8048 -v
./scripts/test-ucsim-i8048.sh
```

The install was verified on 2026-12-12 from upstream µCsim source commit
`59a14ff99efe7e92474faf4c4ddf57b5e4ff0631`, reporting version 0.9.12. The
test assembles Intel HEX, starts the simulator at reset, and requires it to
reach the known instruction at `0x0007`.

## Firmware acceptance

For each ROM candidate, retain the source, assembler command, generated binary
and Intel HEX, SHA-256, disassembly review, and programmer read-back hash.
Until a native Linux simulator is selected, hardware execution remains the
final validation step after assembler/disassembler checks.
