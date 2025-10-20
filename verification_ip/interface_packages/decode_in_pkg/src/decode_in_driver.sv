class decode_in_driver extends uvm_driver #(decode_in_transaction);
    `uvm_component_utils(decode_in_driver)

    decode_in_transaction trans;
    virtual decode_in_driver_bfm bfm;

    function new(string path = "decode_in_driver", uvm_component parent = null);
        super.new(path, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        trans = decode_in_transaction::type_id::create("trans");
    endfunction

    virtual task run_phase(uvm_phase phase);
        forever begin
            seq_item_port.get_next_item(trans);
            bfm.put_transaction(
                trans.enable_decode,
                trans.npc_in,
                trans.dout
                // trans.psr
            );
            seq_item_port.item_done();
        end
    endtask
endclass