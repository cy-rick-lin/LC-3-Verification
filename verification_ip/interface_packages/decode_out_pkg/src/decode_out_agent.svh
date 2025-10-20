class decode_out_agent extends uvm_agent;
    `uvm_component_utils(decode_out_agent)

    decode_out_configuration cfg;
    decode_out_monitor mon;
    decode_out_coverage cov;
    uvm_analysis_port #(decode_out_transaction) agent_port;

    function new(string path = "", uvm_component parent = null);
        super.new(path, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        mon = decode_out_monitor::type_id::create("mon", this);
        cov = decode_out_coverage::type_id::create("cov", this);
        agent_port = new("agent_port", this);
        
        if(!uvm_config_db#(decode_out_configuration)::get(this, "", "decode_out_cfg", cfg))
            `uvm_fatal("No Config For decode_out_agent", {"configuration must be set in: ", get_full_name()})

        mon.bfm = cfg.mon_bfm;
    endfunction

    virtual function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);

        mon.port.connect(agent_port);
        mon.port.connect(cov.analysis_export);
    endfunction

    // virtual function void end_of_elaboration_phase(uvm_phase phase);
    //     super.end_of_elaboration_phase(phase);
    //     this.print_connectivity();
    // endfunction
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
