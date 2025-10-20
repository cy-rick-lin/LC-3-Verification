class decode_out_transaction extends uvm_sequence_item;

    function new(string path = "decode_out_transaction");
        super.new(path);
    endfunction

    LC3_Inst IR;
    bit [15:0] IR_bit;
    logic [15:0] npc_out;
    logic [5:0] E_Control;
    logic [1:0] W_Control;
    logic Mem_Control;
    // logic [2:0] psr;

    // Macro
    time start_time;
    time end_time;
    int transaction_view_h = 0;

    `uvm_object_utils_begin(decode_out_transaction)
        `uvm_field_int(IR, UVM_ALL_ON | UVM_HEX)
        `uvm_field_int(npc_out, UVM_ALL_ON | UVM_HEX)
        `uvm_field_int(E_Control, UVM_ALL_ON | UVM_BIN)
        `uvm_field_int(W_Control, UVM_ALL_ON | UVM_BIN)
        `uvm_field_int(Mem_Control, UVM_ALL_ON | UVM_BIN)
        // `uvm_field_int(psr, UVM_ALL_ON | UVM_DEC)
        `uvm_field_int(start_time, UVM_ALL_ON | UVM_DEC)
        `uvm_field_int(end_time, UVM_ALL_ON | UVM_DEC)
    `uvm_object_utils_end

    // rhs is expected transaction
    virtual function bit do_compare(uvm_object rhs, uvm_comparer comparer);
        decode_out_transaction _rhs;

        do_compare = super.do_compare(rhs, comparer);
        if(!$cast(_rhs, rhs)) begin
            `uvm_error(get_type_name(), "$cast in decode_out_transaction failed!")
            return 0;
        end

        if(
            this.IR != _rhs.IR
            || this.npc_out != _rhs.npc_out
            || this.E_Control != _rhs.E_Control
            || this.W_Control != _rhs.W_Control
            || this.Mem_Control != _rhs.Mem_Control
        )
            return 0;
        else
            return 1;
    endfunction

    virtual function string convert2string();
        LC3_Inst IR = this.IR;
        automatic opcode_t sel_opcode = IR.unknown.opcode;
        automatic string info_string;

        case (sel_opcode)
            ADD, AND:
                if(IR.alu.is_imm)
                    $sformat(info_string, "Instr_to_Dut: OPERATION: %s, DR: %0d, SR1: %0d, Imm5: %0d", op_string[sel_opcode], IR.alu_imm.DR, IR.alu_imm.SR1, `getImm5(IR));
                else
                    $sformat(info_string, "Instr_to_Dut: OPERATION: %s, DR: %0d, SR1: %0d, SR2: %0d", op_string[sel_opcode], IR.alu.DR, IR.alu.SR1, IR.alu.SR2);
            NOT:                $sformat(info_string, "Instr_to_Dut: OPERATION: %s, DR: %0d, SR1: %0d", op_string[sel_opcode], IR.alu_not.DR, IR.alu_not.SR1);
            LD, LDI, LEA:       $sformat(info_string, "Instr_to_Dut: OPERATION: %s, DR: %0d, PCoffset9: %0d", op_string[sel_opcode], IR.mem.DS_R, `getOffset9(IR));
            LDR:                $sformat(info_string, "Instr_to_Dut: OPERATION: %s, DR: %0d, BaseR: %0d, PCoffset6: %0d", op_string[sel_opcode], IR.mem_r.DS_R, IR.mem_r.BaseR, `getOffset6(IR));
            ST, STI:            $sformat(info_string, "Instr_to_Dut: OPERATION: %s, SR: %0d, PCoffset9: %0d", op_string[sel_opcode], IR.mem.DS_R, `getOffset9(IR));
            STR:                $sformat(info_string, "Instr_to_Dut: OPERATION: %s, SR: %0d, BaseR: %0d, PCoffset6: %0d", op_string[sel_opcode], IR.mem_r.DS_R, IR.mem_r.BaseR, `getOffset6(IR));
            BR:                 $sformat(info_string, "Instr_to_Dut: OPERATION: %s, NZP: %3b, PCoffset9: %0d", op_string[sel_opcode], IR.br.NZP, `getOffset9(IR));
            JMP:                $sformat(info_string, "Instr_to_Dut: OPERATION: %s, BaseR: %0d", op_string[sel_opcode], IR.jmp.BaseR);
            default:            $sformat(info_string, "Instr_to_Dut: OPERATION: %s, Fatal Wrong OPCODE", op_string[sel_opcode]);
        endcase
        return $sformatf(info_string);
        // return $sformatf("instr_dout:0x%x npc_in:0x%x enable_decode:0x%x ",IR,npc_in,enable_decode);
    endfunction

    virtual function void add_to_wave(int transaction_viewing_stream_h);
        if (transaction_view_h == 0)
        	transaction_view_h = $begin_transaction(transaction_viewing_stream_h, "decode_out_transaction", start_time);
        //super.add_to_wave(transaction_view_h);
        
        $add_attribute(transaction_view_h, $cast(IR_bit, IR), "IR");
        $add_attribute(transaction_view_h, npc_out, "npc_out");
        $add_attribute(transaction_view_h, E_Control, "E_Control");
        $add_attribute(transaction_view_h, W_Control, "W_Control");
        $add_attribute(transaction_view_h, Mem_Control, "Mem_Control");
        $end_transaction(transaction_view_h, end_time);
        $free_transaction(transaction_view_h);
    endfunction
endclass
