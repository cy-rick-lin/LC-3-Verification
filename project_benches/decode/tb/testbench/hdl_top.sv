`include "uvm_macros.svh"
`include "../../../verification_ip/interface_packages/decode_in_pkg/src/decode_in_if.sv"
`include "../../../verification_ip/interface_packages/decode_in_pkg/decode_in_pkg.sv"
import uvm_pkg::*;
import decode_in_pkg::*;

module hdl_top();
    logic clk;
    logic reset;

    wire enable_decode = decode_in_bus.Decode_Pipelined_port.enable_decode;
    wire [15:0] dout = decode_in_bus.Decode_Pipelined_port.dout;
    wire [15:0] npc_in = decode_in_bus.Decode_Pipelined_port.npc_in;

    wire [15:0] npc_out = decode_out_bus.Decode_Pipelined_port.npc_out;
    wire [15:0] IR = decode_out_bus.Decode_Pipelined_port.IR;
    wire [15:0] E_control = decode_out_bus.Decode_Pipelined_port.E_Control;
    wire [15:0] W_control = decode_out_bus.Decode_Pipelined_port.W_Control;
    wire [15:0] Mem_control = decode_out_bus.Decode_Pipelined_port.Mem_Control;

    decode_in_if decode_in_bus(clk, reset);
    decode_out_if decode_out_bus(clk, reset);
    decode_in_driver_bfm decode_in_drv_bfm(decode_in_bus);
    decode_in_monitor_bfm decode_in_mon_bfm(decode_in_bus);
    decode_out_monitor_bfm decode_out_mon_bfm(decode_out_bus);

    // uvm_config_db#(type)::set(context, instance name, key, value)
    initial begin
        uvm_config_db#(virtual decode_in_driver_bfm)::set(null, "", "decode_in_drv_bfm", decode_in_drv_bfm);
        uvm_config_db#(virtual decode_in_monitor_bfm)::set(null, "", "decode_in_mon_bfm", decode_in_mon_bfm);
        uvm_config_db#(virtual decode_out_monitor_bfm)::set(null, "", "decode_out_mon_bfm", decode_out_mon_bfm);
    end

    always #5 clk = ~clk;
    
    initial begin
        clk = 0;
        reset = 1;

        @(posedge clk)
        reset = 0;
    end

    Decode DUT(
        .clock(decode_in_bus.Decode_Pipelined_port.clock),
        .reset(decode_in_bus.Decode_Pipelined_port.reset),
        .enable_decode(decode_in_bus.Decode_Pipelined_port.enable_decode),
        .dout(decode_in_bus.Decode_Pipelined_port.dout),
        .npc_in(decode_in_bus.Decode_Pipelined_port.npc_in),
        .IR(decode_out_bus.Decode_Pipelined_port.IR),
        .npc_out(decode_out_bus.Decode_Pipelined_port.npc_out),
        .E_Control(decode_out_bus.Decode_Pipelined_port.E_Control),
        .W_Control(decode_out_bus.Decode_Pipelined_port.W_Control),
        .Mem_Control(decode_out_bus.Decode_Pipelined_port.Mem_Control)
    );

endmodule