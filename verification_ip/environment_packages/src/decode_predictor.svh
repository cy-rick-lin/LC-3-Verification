class decode_predictor extends uvm_subscriber #(decode_in_transaction);
    `uvm_component_utils(decode_predictor)

    decode_out_transaction trans;
    uvm_analysis_port #(decode_out_transaction) port;                    // write to scoreboard

    function new(string path, uvm_component parent);
        super.new(path, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        trans = decode_out_transaction::type_id::create("trans");
        port = new("port", this);
    endfunction

    virtual function void write(decode_in_transaction t);
        trans = decode_out_transaction::type_id::create("trans");

        if(decode_model(
            t.dout,
            t.npc_in,
            trans.IR,
            trans.npc_out,
            trans.E_Control,
            trans.W_Control,
            trans.Mem_Control
        )) begin
            `uvm_fatal("decode_predictor", "predictor failed");
        end

        port.write(trans);
    endfunction
endclass