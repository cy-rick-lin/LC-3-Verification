class decode_out_monitor extends uvm_monitor;
    `uvm_component_utils(decode_out_monitor)

    virtual decode_out_monitor_bfm bfm;
    decode_out_transaction trans;
    uvm_analysis_port #(decode_out_transaction) port;
    int transaction_viewing_stream;

    function new(input string path = "decode_out_monitor", uvm_component parent = null);
        super.new(path, parent);
        port = new("port", this);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        trans = decode_out_transaction::type_id::create("trans");
        set_bfm_proxy_handle();
    endfunction

    virtual function void set_bfm_proxy_handle();
        bfm.proxy = this;
    endfunction

    virtual task run_phase(uvm_phase phase);
        wait(bfm.bus.reset === 1);
        @(posedge bfm.bus.clock);
        -> bfm.start;
    endtask

    virtual function void notify_transaction(
        input LC3_Inst IR,
        input logic [15:0] npc_out,
        input logic [5:0] E_Control,
        input logic [1:0] W_Control,
        input logic Mem_Control
    );
        trans = decode_out_transaction::type_id::create("trans");
        trans.IR = IR;
        trans.npc_out = npc_out;
        trans.E_Control = E_Control;
        trans.W_Control = W_Control;
        trans.Mem_Control = Mem_Control;
        port.write(trans);
        analyze(trans);
    endfunction

    virtual function void analyze(decode_out_transaction trans);
        trans.add_to_wave(transaction_viewing_stream);
        `uvm_info("MONITOR_PROXY", trans.convert2string(), UVM_HIGH);
    endfunction
    
    virtual function void start_of_simulation_phase(uvm_phase phase);
        transaction_viewing_stream = $create_transaction_stream({"..",get_full_name(),".","txn_stream"});
    endfunction
endclass