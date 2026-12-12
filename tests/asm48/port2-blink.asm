; Native-asm48 adaptation of firmware/examples/port2-blink.asm.
; The original is preserved unchanged as a historical syntax reference.

.org 0x0000
        jmp start

.org 0x0007
start:
        clr a
        outl p2, a
        call delay
        cpl a
        outl p2, a
        call delay
        jmp start

delay:
        mov r0, #0
        mov r1, #0
loop:
        nop
        djnz r0, loop
        djnz r1, loop
        ret
