SIM_DIR = .
LOG_DIR = ./logs
WAVE_DIR = ./waves
TIMESCALE = -timescale 1ns/100ps

########################################################
# Simulation Options
########################################################
sim_opt = $(TIMESCALE)
sim_opt += -uvm
log_opt = -l $(LOG_DIR)/xrun.log

########################################################
# Compile Options
########################################################




########################################################
# Run Options
########################################################
run:
	vlib work
	vlog +incdir+$(QUESTA_HOME)/verilog_src/uvm-1.1d/src decode_in_pkg.sv
	# vsim -voptargs=+acc +UVM_TESTNAME=test_base top

run_cadence:
	xrun $(sim_opt) -sv decode_in_pkg.sv $(log_opt) -access +rwc

########################################################
# Clean Options
########################################################
clean:
	rm -rf $(LOG_DIR) $(WAVE_DIR)