interface decode_out_monitor_bfm(decode_out_if bus);
    decode_out_pkg::decode_out_monitor proxy;
    event start;
    
    task monitor(
        output logic [15:0] IR, 
        output logic [15:0] npc_out, 
        output logic [5:0] E_Control,
        output logic [1:0] W_Control,
        output logic Mem_Control
        // output logic [2:0] psr
    );
        IR = bus.IR;
        npc_out = bus.npc_out;
        E_Control = bus.E_Control;
        W_Control = bus.W_Control;
        Mem_Control = bus.Mem_Control;
        // psr = bus.psr;
    endtask
    
    initial begin
        @start;
        forever begin
            logic [15:0] IR;
            logic [15:0] npc_out;
            logic [5:0] E_Control;
            logic [1:0] W_Control;
            logic Mem_Control;

            @(posedge bus.clock iff bus.npc_out >= 16'h3000);
            
            monitor(IR, npc_out, E_Control, W_Control, Mem_Control);
            if (proxy != null) begin
                proxy.notify_transaction(IR, npc_out, E_Control, W_Control, Mem_Control);
            end
        end
    end
endinterface