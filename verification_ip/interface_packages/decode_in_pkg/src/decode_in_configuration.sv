class decode_in_configuration extends uvm_object;
    `uvm_object_utils(decode_in_configuration)

    virtual decode_in_driver_bfm drv_bfm;
    virtual decode_in_monitor_bfm mon_bfm;

    int seq_num = 0;

    function new(string path = "");
        super.new(path);
    endfunction

    virtual function void initialize(string path, string interface_name, uvm_active_passive_enum activity);
        // super.initialize(path, interface_name, activity);

        if(!uvm_config_db#(virtual decode_in_monitor_bfm)::get(null, "", {interface_name, "mon_bfm"}, mon_bfm))
            `uvm_fatal("NO decode_monitor_bfm", {"virtual interface must be set for: ", get_full_name(), ".mon_bfm"});

        if(!uvm_config_db#(virtual decode_in_driver_bfm)::get(null, "", {interface_name, "drv_bfm"}, drv_bfm))
            `uvm_fatal("No_decode_driver_bfm", {"virtual interface must be set for: ", get_full_name(), ".drv_bfm"});

        // uvm_config_db#(int)::get(this, "", "seq_num", seq_num);
        uvm_config_db#(uvm_active_passive_enum)::set(null, path, "is_active", activity);
        uvm_config_db#(decode_in_configuration)::set(null, path, "decode_in_cfg", this);
    endfunction

    virtual function string convert2string();
        return $sformatf("sequence_number = %d, driver_bfm = %s, monitor_bfm = %s", 
            seq_num, 
            drv_bfm == null ? "null" : "set", 
            mon_bfm == null ? "null" : "set"
        );
    endfunction
endclass