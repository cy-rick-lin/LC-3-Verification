class decode_in_rand_sequence extends decode_in_sequence_base;
    `uvm_object_utils(decode_in_rand_sequence)

    int seq_num;

    function new(string name = "decode_in_rand_sequence");
        super.new(name);
    endfunction

    virtual task body();
        trans = decode_in_transaction::type_id::create("trans");
        
        start_item(trans);
        assert(trans.randomize());
        finish_item(trans);
    endtask
endclass