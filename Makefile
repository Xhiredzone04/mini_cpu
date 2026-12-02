.RECIPEPREFIX = >
PROG ?= countdown
SRC  = alu.v regfile.v pc.v imem.v cpu.v

.PHONY: run test clean

run:
> python3 asm.py programs/$(PROG).asm -o imem.v
> iverilog -o sim $(SRC) cpu_tb.v
> vvp sim

test:
> iverilog -o sim_alu alu.v alu_tb.v && vvp sim_alu
> iverilog -o sim_rf regfile.v regfile_tb.v && vvp sim_rf
> iverilog -o sim_fetch pc.v imem.v fetch_tb.v && vvp sim_fetch

clean:
> rm -f sim sim_alu sim_rf sim_fetch *.vcd

.PHONY: check
check:
> ./run_tests.sh
