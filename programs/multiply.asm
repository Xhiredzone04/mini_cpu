; r3 = 3 * 4 by repeated addition
        LDI r1, 4        ; loop counter
        LDI r2, 3        ; value to add
        LDI r4, 1        ; constant 1
loop:   ADD r3, r3, r2
        SUB r1, r1, r4
        JEQ r1, r0, done
        JMP loop
done:   HALT
