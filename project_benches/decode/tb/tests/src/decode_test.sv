class decode_test extends uvm_test;
    `uvm_component_utils(decode_test)

    decode_env_configuration env_cfg;
    decode_environment env;
    decode_in_rand_sequence seq;

    uvm_active_passive_enum in_agt_activity = UVM_ACTIVE;
    uvm_active_passive_enum out_agt_activity = UVM_PASSIVE;

    string interface_name_decode_in = "decode_in_";
    string interface_name_decode_out = "decode_out_";

    int seq_num = 50;
    int scoreboard_drain_time = 20;


    function new(string path = "decode_test", uvm_component parent = null);
        super.new(path, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        env_cfg = decode_env_configuration::type_id::create("env_cfg", this);        
        env_cfg.initialize(
            {get_full_name(), ".env"},
            interface_name_decode_in,                                          // the bfm name used in hdl_top
            interface_name_decode_out,
            in_agt_activity,
            out_agt_activity
        );

        env  = decode_environment::type_id::create("env", this);
        seq = decode_in_rand_sequence::type_id::create("seq", this);


        // uvm_config_db#(int)::set(this, "*", "seq_num", seq_num);
        env_cfg.decode_in_cfg.seq_num = seq_num;
        env.env_cfg = env_cfg;
    endfunction

    virtual task run_phase(uvm_phase phase);
        phase.phase_done.set_drain_time(this, scoreboard_drain_time);

        phase.raise_objection(this);
        repeat(seq_num) seq.start(env.decode_in_agt.seqr);                // (seqr, null, 100)
        `uvm_info("decode_test", "Entering decode_test::ready to drop objection", UVM_HIGH)
        phase.drop_objection(this);
    endtask

    virtual function void end_of_elaboration_phase(uvm_phase phase);
        super.end_of_elaboration_phase(phase);
        uvm_top.print_topology();
    endfunction
endclass