; original demo: count r1 down from 3 to 0, then stop
        LDI r1, 3
        LDI r2, 1
loop:   SUB r1, r1, r2
        JEQ r1, r0, done
        JMP loop
done:   HALT
