// interface decode_in_monitor_bfm(decode_in_if bus);
//     task monitor(
//         output logic enable_decode,
//         output logic [15:0] npc_in,
//         output logic [15:0] dout
//         // output logic [2:0] psr
//     );
//         @(posedge bus.clock iff bus.enable_decode === 1);
//         enable_decode = bus.enable_decode;
//         npc_in = bus.npc_in;
//         dout = bus.dout;
//         // psr = bus.psr;
//     endtask
// endinterface


interface decode_in_monitor_bfm(decode_in_if bus);
    decode_in_pkg::decode_in_monitor proxy;
    event start;
    event stop;
    
    task monitor(
        output logic enable_decode, 
        output logic [15:0] npc_in, 
        output logic [15:0] dout
        // output logic [2:0] psr
    );
        @(posedge bus.clock iff bus.enable_decode === 1);
        enable_decode = bus.enable_decode;
        npc_in = bus.npc_in;
        dout = bus.dout;
        // psr = bus.psr;
    endtask
    
    initial begin
        @start;

        forever begin
            logic _enable_decode;
            logic [15:0] _npc_in, _dout;
            
            monitor(_enable_decode, _npc_in, _dout);
            if (proxy != null) begin
                proxy.notify_transaction(_enable_decode, _dout, _npc_in);
            end
        end
    end

    task wait_for_reset();
        wait(bus.reset === 1);
    endtask
endinterface