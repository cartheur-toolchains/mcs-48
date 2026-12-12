# Imported reference materials

The files in `docs/reference/` and `firmware/examples/` are unmodified
historical MCS-48 reference text and example assembly sources imported from
Petster's local `tools/` collection on 2026-12-12. They are retained for
instruction-set cross-checking and syntax migration to the native assembler.

| Repository path | Original path | Use |
| --- | --- | --- |
| `docs/reference/8048-clearing-house.txt` | `tools/8048/8048.txt` | Family overview |
| `docs/reference/8048-pins.txt` | `tools/8048/8048pins.txt` | Pinout reference |
| `docs/reference/8048-instructions.txt` | `tools/8048/instr.txt` | Instruction-set reference |
| `docs/reference/8048-utilities.txt` | `tools/8048/8048utls.txt` | Historical tool index |
| `docs/reference/mca-assembler-reference.txt` | `tools/MCA/mca.txt` | Historical assembler syntax/reference |
| `firmware/examples/mca1.asm` | `tools/MCA/mca1.asm` | Light-controller example |
| `firmware/examples/mca2.asm` | `tools/MCA/mca2.asm` | Second MCA example |
| `firmware/examples/sonar2.asm` | `tools/8048/sonar2.asm` | Sonar example |
| `firmware/examples/port2-blink.asm` | `tools/8048/test.asm` | Small native-asm48 syntax example |

`docs/reference/SHA256SUMS` is the integrity manifest for all imported files.
These are reference files, not asserted as authoritative device specifications;
firmware releases must cite the applicable Intel data sheet/manual as well.
