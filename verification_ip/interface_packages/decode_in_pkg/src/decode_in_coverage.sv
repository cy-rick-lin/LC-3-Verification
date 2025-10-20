class decode_in_coverage extends uvm_subscriber #(decode_in_transaction);
    `uvm_component_utils(decode_in_coverage)

    // uvm_analysis_imp #(decode_in_transaction, decode_in_coverage) imp;        no need, uvm_subsriber has axp
    decode_in_transaction trans;

    covergroup decode_in_cover_group;
        enable_cover_group: coverpoint trans.enable_decode;
        dout_cover_group: coverpoint trans.dout;
    endgroup

    function new(string path = "decode_in_coverage", uvm_component parent = null);
        super.new(path, parent);
        decode_in_cover_group = new;
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        trans = decode_in_transaction::type_id::create("trans");
        // imp = new("imp", this);
    endfunction

    function void write(decode_in_transaction t);
        trans = t;
        // `uvm_info("decode_in_coverage", trans.convert2string(), UVM_NONE);
        decode_in_cover_group.sample();
    endfunction
endclass