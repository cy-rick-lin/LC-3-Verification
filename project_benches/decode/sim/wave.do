onerror resume
wave tags sim 
wave update off
wave zoom range 0 383
wave add hdl_top.clk -tag sim -radix hexadecimal
wave add hdl_top.reset -tag sim -radix hexadecimal
wave add hdl_top.enable_decode -tag sim -radix hexadecimal
wave add hdl_top.npc_in -tag sim -radix hexadecimal
wave add hdl_top.dout -tag sim -radix hexadecimal
wave add hdl_top.npc_out -tag sim -radix hexadecimal -select
wave spacer {}
wave add hdl_top.IR -tag sim -radix hexadecimal
wave add hdl_top.E_control -tag sim -radix hexadecimal
wave add hdl_top.W_control -tag sim -radix hexadecimal
wave add hdl_top.Mem_control -tag sim -radix hexadecimal
wave update on
wave top 0
wave marker add {Cursor 1} 5000ns Yellow
