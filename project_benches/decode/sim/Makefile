SIM_DIR = .
LOG_DIR = ./logs
WAVE_DIR = ./waves
TIMESCALE = -timescale 1ns/100ps

export proj_home = $(PWD)/../../..

########################################################
# Simulation Options
########################################################
file_opt = -sv report.sv

sim_opt = $(TIMESCALE)
sim_opt += -uvm
sim_opt += -incdir $(decode_in_src)
sim_opt += -incdir $(decode_test_src)

log_opt = -l $(LOG_DIR)/run.log
debug_opt = +UVM_VERBOSITY=UVM_MEDIUM

########################################################
# Compile Options
########################################################
comp_pkg:
	xrun $(sim_opt) -sv $(decode_in_pkg) -access +rwc
	xrun $(sim_opt) -sv $(decode_test_pkg) -access +rwc

########################################################
# Run Options 
########################################################
comp_decode_in_pkg:
	vlog $(log_opt) -sv +incdir+../../../verification_ip/interface_packages/decode_in_pkg \
	../../../verification_ip/interface_packages/decode_in_pkg/decode_in_pkg.sv \
	../../../verification_ip/interface_packages/decode_in_pkg/src/decode_in_if.sv \
	../../../verification_ip/interface_packages/decode_in_pkg/src/decode_in_driver_bfm.sv \
	../../../verification_ip/interface_packages/decode_in_pkg/src/decode_in_monitor_bfm.sv

comp_decode_out_pkg:
	vlog $(log_opt) -sv +incdir+../../../verification_ip/interface_packages/decode_out_pkg \
	../../../verification_ip/interface_packages/decode_out_pkg/decode_out_pkg.sv \
	../../../verification_ip/interface_packages/decode_out_pkg/src/decode_out_if.sv \
	../../../verification_ip/interface_packages/decode_out_pkg/src/decode_out_monitor_bfm.sv

comp_predictor_pkg:
	vlog $(log_opt) -sv +incdir+../../../verification_ip/environment_packages/predictor_pkg \
	../../../verification_ip/environment_packages/predictor_pkg/predictor_pkg.sv

comp_env_pkg:
	vlog $(log_opt) -sv +incdir+../../../verification_ip/environment_packages \
	../../../verification_ip/environment_packages/env_pkg.sv

comp_decode_rtl:
	vlog $(log_opt) -sv ../rtl/data_defs.v ../rtl/Decode_Pipelined.v

comp_decode_test_pkg:
	vlog $(log_opt) -sv +incdir+../tb/tests ../tb/tests/decode_test_pkg.sv

comp_testbench:
	vlog $(log_opt) -sv ../tb/testbench/hdl_top.sv ../tb/testbench/hvl_top.sv

comp_opt:
	vopt hdl_top hvl_top -o hvl_top_opt +designfile=design.bin -debug,livesim

p1_debug: comp_decode_rtl comp_decode_in_pkg comp_decode_out_pkg comp_decode_test_pkg comp_testbench comp_opt
	vsim $(log_opt) hvl_top_opt -sv_seed 1 +UVM_TESTNAME=decode_test +notimingchecks -suppress 8887 -visualizer=design.bin -qwavedb=+signal+memory+class+transaction -classdebug -uvmcontrol=all -do " set NoQuitOnFinish 1;onbreak {resume};run 0; run -all; do wave.do;"  

p2_debug: comp_decode_rtl comp_decode_in_pkg comp_decode_out_pkg comp_predictor_pkg comp_env_pkg comp_decode_test_pkg comp_testbench comp_opt
	vsim $(log_opt) $(debug_opt) hvl_top_opt -sv_seed 1 +UVM_TESTNAME=decode_test +notimingchecks -suppress 8887 -visualizer=design.bin -qwavedb=+signal+memory+class+transaction -classdebug -uvmcontrol=all -do " set NoQuitOnFinish 1;onbreak {resume};run 0; run -all; do wave.do;" | tee ./logs/run.log

run: comp_decode_rtl comp_decode_in_pkg comp_decode_out_pkg comp_predictor_pkg comp_env_pkg comp_decode_test_pkg comp_testbench comp_opt
	vsim $(log_opt) $(debug_opt) -batch -sv_seed 3 +UVM_TESTNAME=decode_test +notimingchecks -suppress 8887 -classdebug -uvmcontrol=all -do " coverage save -onexit test_top.ucdb; set IterationLimit 140000; set NoQuitOnFinish 1; onbreak {resume}; run -all; exit;" hdl_top hvl_top

view_coverage_visualizer:
	visualizer -viewcov ./test_top.ucdb

view_coverage_vsim:
	vsim -viewcov ./test_top.ucdb

coverage_report:
	vcover report -cvg -details -output coverage_report.txt test_top.ucdb

clean:
	rm -rf work
	rm -rf design.bin
	rm -rf qwave.db
	rm -rf *.log
	rm -rf ./logs/*.log
	rm *.ucdb
	rm coverage_report.txt

