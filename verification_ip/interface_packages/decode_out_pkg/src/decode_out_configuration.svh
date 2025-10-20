class decode_out_configuration extends uvm_object;
    `uvm_object_utils(decode_out_configuration)

    virtual decode_out_monitor_bfm mon_bfm;

    int seq_num = 0;

    function new(string path = "");
        super.new(path);
    endfunction

    virtual function void initialize(string path, string interface_name, uvm_active_passive_enum activity);
        // super.initialize(path, interface_name, activity);

        if(!uvm_config_db#(virtual decode_out_monitor_bfm)::get(null, "", {interface_name, "mon_bfm"}, mon_bfm))
            `uvm_fatal("NO decode_monitor_bfm", {"virtual interface must be set for: ", get_full_name(), ".mon_bfm"});

        uvm_config_db#(uvm_active_passive_enum)::set(null, path, "is_active", activity);
        uvm_config_db#(decode_out_configuration)::set(null, path, "decode_out_cfg", this);
    endfunction

    virtual function string convert2string();
        return $sformatf("monitor_bfm = %s", mon_bfm == null ? "null" : "set");
    endfunction
endclass