class decode_env_configuration extends uvm_object;
    `uvm_object_utils(decode_env_configuration)

    decode_in_configuration decode_in_cfg;
    decode_out_configuration decode_out_cfg;

    function new(string path = "decode_env_configuration");
        super.new(path);
    endfunction

    function void initialize(string path, string interface_name_decode_in, string interface_name_decode_out, uvm_active_passive_enum activity_agt_in, uvm_active_passive_enum activity_agt_out);
        decode_in_cfg = decode_in_configuration::type_id::create("decode_in_cfg", null);
        decode_out_cfg = decode_out_configuration::type_id::create("decode_out_cfg", null);

        decode_in_cfg.initialize(
            {path, ".decode_in_agt"},
            interface_name_decode_in,
            activity_agt_in
        );
        decode_out_cfg.initialize(
            {path, ".decode_out_agt"},
            interface_name_decode_out,
            activity_agt_out
        );

        uvm_config_db#(decode_env_configuration)::set(null, "", "decode_env_cfg", this);
    endfunction

    virtual function string convert2string();
        return $sformatf(
            "decode_in_cfg = %s", "decode_out_cfg = %s", 
            decode_in_cfg == null ? "null" : "set", 
            decode_out_cfg == null ? "null" : "set"
        );
    endfunction
endclass