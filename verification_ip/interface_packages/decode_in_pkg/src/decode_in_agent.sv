class decode_in_agent extends uvm_agent;
    `uvm_component_utils(decode_in_agent)

    decode_in_configuration cfg;
    decode_in_driver drv;
    decode_in_monitor mon;
    decode_in_coverage cov;
    uvm_sequencer #(decode_in_transaction) seqr;
    uvm_analysis_port #(decode_in_transaction) agent_port;

    function new(string path = "", uvm_component parent = null);
        super.new(path, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        mon = decode_in_monitor::type_id::create("mon", this);
        cov = decode_in_coverage::type_id::create("cov", this);
        agent_port = new("agent_port", this);
        
        if(!uvm_config_db#(decode_in_configuration)::get(this, "", "decode_in_cfg", cfg))
            `uvm_fatal("No Config For decode_in_agent", {"configuration must be set in: ", get_full_name()})

        mon.bfm = cfg.mon_bfm;

        // Active for driving stimulus, passive for just monitoring
        if(get_is_active() == UVM_ACTIVE) begin
            drv = decode_in_driver::type_id::create("drv", this);
            drv.bfm = cfg.drv_bfm;
            seqr = uvm_sequencer#(decode_in_transaction)::type_id::create("seqr", this);
        end
    endfunction

    virtual function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);

        mon.port.connect(cov.analysis_export);
        mon.port.connect(agent_port);

        if(get_is_active() == UVM_ACTIVE) begin
            drv.seq_item_port.connect(seqr.seq_item_export);
        end
    endfunction
endclass


//                                      which child components this config is applied to
//                                      - exact instance name
//                                      - * (all matched children)
//                                      - "" (current component)
//                                      |
// uvm_config_db#(type)::get(context, instance name, key, value)
//                            |                       |     \
//                            - null(all hierarchy)   |      \
//                            - this                  |      The name we use in this class or module
//                                                    |
//                                                    |
//                                                    |
//                                                   key to get or set value
