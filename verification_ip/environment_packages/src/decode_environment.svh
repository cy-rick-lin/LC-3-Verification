class decode_environment extends uvm_env;
    `uvm_component_utils(decode_environment)

    decode_in_agent decode_in_agt;
    decode_out_agent decode_out_agt;
    decode_env_configuration env_cfg;
    decode_scoreboard decode_scb;
    decode_predictor decode_pred;

    function new(string path, uvm_component parent);
        super.new(path, parent);
    endfunction
    
    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        decode_in_agt = decode_in_agent::type_id::create("decode_in_agt", this);
        decode_pred = decode_predictor::type_id::create("decode_pred", this);
        decode_out_agt = decode_out_agent::type_id::create("decode_out_agt", this);
        decode_scb = decode_scoreboard::type_id::create("decode_scb", this);

        decode_in_agt.cfg = env_cfg.decode_in_cfg;
        decode_out_agt.cfg = env_cfg.decode_out_cfg;

        decode_in_agt.is_active = UVM_ACTIVE;
        decode_out_agt.is_active = UVM_PASSIVE;
    endfunction

    virtual function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);

        decode_in_agt.agent_port.connect(decode_pred.analysis_export);
        decode_pred.port.connect(decode_scb.predict_exp);
        decode_out_agt.agent_port.connect(decode_scb.actual_exp);
    endfunction

    virtual function void end_of_elaboration_phase(uvm_phase phase);
        uvm_port_list q1;
        uvm_port_list q2;
        uvm_port_list q3;

        super.end_of_elaboration_phase(phase);

        decode_in_agt.agent_port.get_connected_to(q1);
        decode_pred.port.get_connected_to(q2);
        decode_out_agt.agent_port.get_connected_to(q3);

        foreach(q1[i])
            `uvm_info("decode_environment", $sformatf("q1[%d]: %p", i, q1[i]), UVM_HIGH);
        
        foreach(q2[i])
            `uvm_info("decode_environment", $sformatf("q2[%d]: %p", i, q2[i]), UVM_HIGH);
        
        foreach(q3[i])
            `uvm_info("decode_environment", $sformatf("q3[%d]: %p", i, q3[i]), UVM_HIGH);
        

    endfunction
endclass