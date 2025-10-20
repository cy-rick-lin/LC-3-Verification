class decode_in_monitor extends uvm_monitor;
    `uvm_component_utils(decode_in_monitor)

    virtual decode_in_monitor_bfm bfm;
    decode_in_transaction trans;
    uvm_analysis_port #(decode_in_transaction) port;
    int transaction_viewing_stream;

    function new(input string inst = "decode_in_monitor", uvm_component parent = null);
        super.new(inst, parent);
        port = new("port", this);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        trans = decode_in_transaction::type_id::create("trans");
        set_bfm_proxy_handle();
    endfunction

    virtual function void set_bfm_proxy_handle();
        bfm.proxy = this;
    endfunction

    virtual task run_phase(uvm_phase phase);
        bfm.wait_for_reset();
        -> bfm.start;
    endtask

    virtual function void notify_transaction(
        input logic enable_decode,
        input LC3_Inst dout,
        input logic [15:0] npc_in
    );
        trans = decode_in_transaction::type_id::create("trans");
        trans.enable_decode = enable_decode;
        trans.npc_in = npc_in;
        trans.dout = dout;
        port.write(trans);
        analyze(trans);
    endfunction

    virtual function void analyze(decode_in_transaction trans);
        trans.add_to_wave(transaction_viewing_stream);
        `uvm_info("MONITOR_PROXY", trans.convert2string(), UVM_HIGH);
    endfunction
    
    virtual function void start_of_simulation_phase(uvm_phase phase);
        transaction_viewing_stream = $create_transaction_stream({"..",get_full_name(),".","txn_stream"});
    endfunction
endclass