// ********************************************************
// See UVM 1.2 class reference sec 21.5 about TLM Implementation Port Declaration Macros

`uvm_analysis_imp_decl(_predict)
`uvm_analysis_imp_decl(_actual)

class decode_scoreboard extends uvm_scoreboard;
    `uvm_component_utils(decode_scoreboard)

    uvm_analysis_imp_predict#(decode_out_transaction, decode_scoreboard) predict_exp;
    uvm_analysis_imp_actual#(decode_out_transaction, decode_scoreboard) actual_exp;

    decode_out_transaction predict_queue [$];
    int match_count=0, mismatch_count=0; 

    function new(input string path, uvm_component parent);
        super.new(path, parent);
        predict_exp = new("predict_exp", this);
        actual_exp = new("actual_exp", this);
    endfunction

    virtual function void write_predict(decode_out_transaction trans);
        predict_queue.push_back(trans);
    endfunction

    virtual function void write_actual(decode_out_transaction trans);
        `uvm_info("decode_scoreboard", "Entering scoreboard::write_actual", UVM_HIGH)
        if(predict_queue.size() == 0)
            `uvm_error("decode_scoreboard", "predict_queue is empty!")

        else begin
            decode_out_transaction trans_predict = predict_queue.pop_front();

            if(trans.compare(trans_predict)) begin
                `uvm_info("decode_scoreboard", $sformatf("transaction match! trans: %s", trans.convert2string()), UVM_MEDIUM)
                match_count++;
            end
            else begin
                `uvm_error("decode_scoreboard", $sformatf("transaction mismatch! trans: %s, trans_predict: %s", trans.convert2string(), trans_predict.convert2string()))
                mismatch_count++;
            end
        end
    endfunction

    function void report_phase(uvm_phase phase);
        super.report_phase(phase);
        `uvm_info("decode_scoreboard", $sformatf("match_count: %d, mismatch_count: %d, total transaction: %d", match_count, mismatch_count, match_count + mismatch_count), UVM_MEDIUM)
    endfunction
endclass