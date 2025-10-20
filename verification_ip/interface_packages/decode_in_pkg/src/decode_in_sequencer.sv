class decode_in_sequencer extends uvm_sequencer #(decode_in_transaction);
    `uvm_component_utils(decode_in_sequencer)
    decode_in_configuration cfg;

    function new(string path, uvm_component parent);
        super.new(path, parent);
    endfunction
endclass