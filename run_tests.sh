#!/usr/bin/env bash
# Self-checking regression: assemble each program, simulate it, check a register.
cd "$(dirname "$0")"
mkdir -p build
pass=0; fail=0

check() {   # name  program  reg  expected  cycles
    if ! python3 asm.py "programs/$2.asm" -o build/imem.v > /dev/null; then
        echo "FAIL  $1 (assembler error)"; fail=$((fail+1)); return
    fi
    iverilog -o build/sim -DREG="$3" -DVAL="$4" -DCYC="$5" \
        alu.v regfile.v pc.v cpu.v build/imem.v cpu_check_tb.v || { echo "FAIL  $1 (compile error)"; fail=$((fail+1)); return; }
    if vvp build/sim | grep -q "^PASS"; then
        echo "PASS  $1"; pass=$((pass+1))
    else
        echo "FAIL  $1: $(vvp build/sim | grep -E '^FAIL')"; fail=$((fail+1))
    fi
}

check "countdown reaches r1=0"   countdown 1 0  20
check "add gives r3=12"          add       3 12 10
check "multiply gives r3=12"     multiply  3 12 30
check "SHL twice gives r2=12"    shifts    2 12 20
check "SHR gives r3=6"           shifts    3 6  20
check "MOV copies to r4=6"       shifts    4 6  20

echo "----"; echo "$pass passed, $fail failed"
[ "$fail" -eq 0 ]
