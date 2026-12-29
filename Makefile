GHDL      ?= ghdl
GTKWAVE   ?= gtkwave
GHDL_STD  ?= --std=08
STOP_TIME ?= 200ns

OUT_DIR   := REPORT/output_screenshots
CPU_VCD   := $(OUT_DIR)/riscv_processor.vcd
ALU_VCD   := $(OUT_DIR)/alu.vcd

VHDL_SRCS := \
	VHDL/alu.vhdl \
	VHDL/register_file.vhdl \
	VHDL/control_unit.vhdl \
	VHDL/instruction_memory.vhdl \
	VHDL/data_memory.vhdl \
	VHDL/program_counter.vhdl \
	VHDL/immediate_generator.vhdl \
	VHDL/riscv_processor.vhdl

CPU_TB    := TESTBENCH/riscv_testbench.vhdl
ALU_TB    := TESTBENCH/alu_testbench.vhdl

.PHONY: all compile sim alu wave clean

all: sim

$(OUT_DIR):
	mkdir -p $(OUT_DIR)

compile:
	$(GHDL) -a $(GHDL_STD) $(VHDL_SRCS) $(CPU_TB) $(ALU_TB)

sim: compile $(OUT_DIR)
	$(GHDL) -e $(GHDL_STD) riscv_testbench
	$(GHDL) -r $(GHDL_STD) riscv_testbench --stop-time=$(STOP_TIME) --vcd=$(CPU_VCD)

alu: compile $(OUT_DIR)
	$(GHDL) -e $(GHDL_STD) alu_tb
	$(GHDL) -r $(GHDL_STD) alu_tb --vcd=$(ALU_VCD)

wave: $(CPU_VCD)
	$(GTKWAVE) $(CPU_VCD)

clean:
	$(GHDL) --remove $(GHDL_STD) || true
	rm -f work-obj*.cf $(CPU_VCD) $(ALU_VCD)
