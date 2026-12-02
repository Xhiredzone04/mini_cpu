; test SHL, SHR, MOV
        LDI r1, 3
        SHL r2, r1       ; r2 = 6
        SHL r2, r2       ; r2 = 12
        SHR r3, r2       ; r3 = 6
        MOV r4, r3       ; r4 = 6
        HALT
