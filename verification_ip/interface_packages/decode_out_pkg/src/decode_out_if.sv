interface decode_out_if(
    input logic clock,
    input logic reset
);

    logic [15:0] npc_in;
    logic enable_decode;
    logic [15:0] dout;
    // logic [2:0] psr;

    logic [15:0] IR;               // Instruction dout
    logic [15:0] npc_out;
    logic [5:0] E_Control;         // EX stage control
    logic [1:0] W_Control;         // WB stage control
    logic Mem_Control;             // MEM stage control

    modport Decode_Pipelined_port(
        input clock,
        input reset,
        input enable_decode,
        input npc_in,
        input dout,
        output IR,
        output npc_out,
        output E_Control,
        output W_Control,
        output Mem_Control
    );
endinterface