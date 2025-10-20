interface decode_in_driver_bfm(decode_in_if bus);
    task put_transaction(
        input logic enable_decode,
        input logic [15:0] npc_in,
        input logic [15:0] dout
        // input logic [2:0] psr
    );
        @(posedge bus.clock);
        bus.enable_decode <= enable_decode;
        bus.npc_in <= npc_in;
        bus.dout <= dout;
        // bus.psr <= psr;
    endtask

    // task reset();
    //     bus.reset = 1;
    //     @(posedge bus.clock);
    //     bus.reset = 0;
    // endtask
endinterface