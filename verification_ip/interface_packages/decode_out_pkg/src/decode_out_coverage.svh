class decode_out_coverage extends uvm_subscriber #(decode_out_transaction);
    `uvm_component_utils(decode_out_coverage)

    decode_out_transaction trans;

    covergroup decode_out_basic_cg;
        npc_out_cover_group: coverpoint trans.npc_out;
        E_Control_cover_group: coverpoint trans.E_Control;
        W_Control_cover_group: coverpoint trans.W_Control;
        Mem_Control_cover_group: coverpoint trans.Mem_Control;
        op_code_cover_group: coverpoint trans.IR.unknown.opcode;
    endgroup

    // covergroup decode_out_E_control_cg;
    //     alu_control_cover_group: coverpoint trans.E_Control.alu_control;
    //     pcselect1_cover_group: coverpoint trans.E_Control.pcselect1;
    //     pcselect2_cover_group: coverpoint trans.E_Control.pcselect2;
    //     op2select_cover_group: coverpoint trans.E_Control.op2select;
    // endgroup

    function new(string path, uvm_component parent);
        super.new(path, parent);
        decode_out_basic_cg = new;
        // decode_out_E_control_cg = new;
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        trans = decode_out_transaction::type_id::create("trans");
    endfunction

    function void write(decode_out_transaction t);
        trans = t;
        // `uvm_info("decode_in_coverage", trans.convert2string(), UVM_NONE);
        decode_out_basic_cg.sample();
    endfunction
endclass