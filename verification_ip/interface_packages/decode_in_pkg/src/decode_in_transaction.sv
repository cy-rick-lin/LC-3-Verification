class decode_in_transaction extends uvm_sequence_item;

    function new(string path = "decode_in_transaction");
        super.new(path);
    endfunction

    rand logic enable_decode;
    rand logic [15:0] npc_in;
    rand LC3_Inst dout;
    // rand logic [2:0] psr;

    // Macro
    time start_time;
    time end_time;
    int transaction_view_h = 0;

    // constraints
    constraint enable_constraint {
        enable_decode == 1;
    }

    constraint npc_constraint {
        npc_in == 16'h3000;
    }

    constraint legal_opcode {
        !(dout.unknown.opcode inside {4'd4, 4'd8, 4'd13, 4'd15});
    }

    constraint legal_ALU_t {
        if((dout.unknown.opcode == ADD | dout.unknown.opcode == AND) & !dout.alu.is_imm) {
            dout.alu.zero2 == 2'b0;
        }
    }

    constraint legal_ALU_NOT_t {
        if(dout.unknown.opcode == NOT) {
            dout.alu_not.zero6 == 6'b111111;
        }
    }

    constraint legal_BR_t {
        if(dout.unknown.opcode == BR) {
            dout.br.NZP != 3'b000;
        }
    }

    constraint legal_JMP_t {
        if(dout.unknown.opcode == JMP) {
            dout.jmp.zero3 == 3'b0;
            dout.jmp.zero6 == 6'b0;
        }
    }

    `uvm_object_utils_begin(decode_in_transaction)
        `uvm_field_int(enable_decode, UVM_ALL_ON | UVM_BIN)
        `uvm_field_int(npc_in, UVM_ALL_ON | UVM_HEX)
        `uvm_field_int(dout, UVM_ALL_ON | UVM_HEX)
        // `uvm_field_int(psr, UVM_ALL_ON | UVM_DEC)
        `uvm_field_int(start_time, UVM_ALL_ON | UVM_DEC)
        `uvm_field_int(end_time, UVM_ALL_ON | UVM_DEC)
    `uvm_object_utils_end

    virtual function string convert2string();
        automatic opcode_t sel_opcode = dout.unknown.opcode;
        automatic string info_string;
        automatic bit [15:0] IR;
        $cast(IR, dout); //this is task version of dynamic cast as we are confident dout can be assigned into IR
        // return $sformatf("instr_dout:0x%x npc_in:0x%x enable_decode:0x%x ",dout,npc_in,enable_decode);
        // select different and print different info
        case (sel_opcode)
            ADD, AND:if(dout.alu.is_imm)    $sformat(info_string, "Instr_to_Dut: OPERATION: %s, DR: %0d, SR1: %0d, Imm5: %0d", op_string[sel_opcode], dout.alu_imm.DR, dout.alu_imm.SR1, `getImm5(IR));
                    else                        $sformat(info_string, "Instr_to_dut: OPERATION: %s, DR: %0d, SR1: %0d, SR2: %0d", op_string[sel_opcode], dout.alu.DR, dout.alu.SR1, dout.alu.SR2);
            NOT:        $sformat(info_string, "Instr_to_Dut: OPERATION: %s, DR: %0d, SR1: %0d", op_string[sel_opcode], dout.alu_not.DR, dout.alu_not.SR1);
            LD, LDI, LEA: $sformat(info_string, "Instr_to_Dut: OPERATION: %s, DR: %0d, PCoffset9: %0d", op_string[sel_opcode], dout.mem.DS_R, `getOffset9(IR));
            LDR:        $sformat(info_string, "Instr_to_Dut: OPERATION: %s, DR: %0d, BaseR: %0d, PCoffset6: %0d", op_string[sel_opcode], dout.mem_r.DS_R, dout.mem_r.BaseR, `getOffset6(IR));
            ST, STI:     $sformat(info_string, "Instr_to_Dut: OPERATION: %s, SR: %0d, PCoffset9: %0d", op_string[sel_opcode], dout.mem.DS_R, `getOffset9(IR));
            STR:        $sformat(info_string, "Instr_to_Dut: OPERATION: %s, SR: %0d, BaseR: %0d, PCoffset6: %0d", op_string[sel_opcode], dout.mem_r.DS_R, dout.mem_r.BaseR, `getOffset6(IR));
            BR:         $sformat(info_string, "Instr_to_Dut: OPERATION: %s, NZP: %3b, PCoffset9: %0d", op_string[sel_opcode], dout.br.NZP, `getOffset9(IR));
            JMP:        $sformat(info_string, "Instr_to_Dut: OPERATION: %s, BaseR: %0d", op_string[sel_opcode], dout.jmp.BaseR);
            default:    $sformat(info_string, "Instr_to_Dut: OPERATION: %s, Fatal Wrong OPCODE", op_string[sel_opcode]);
        endcase
        return $sformatf(info_string);
        // return $sformatf("instr_dout:0x%x npc_in:0x%x enable_decode:0x%x ",dout,npc_in,enable_decode);
        
    endfunction

    virtual function void add_to_wave(int transaction_viewing_stream_h);
        bit [15:0] trans_dout;
        $cast(trans_dout, dout); // cast type union into bit vector because $add_attribute does not support union type.
         
        if (transaction_view_h == 0)
        	transaction_view_h = $begin_transaction(transaction_viewing_stream_h, "decode_in_transaction", start_time);
        //super.add_to_wave(transaction_view_h);
        
        $add_attribute(transaction_view_h, trans_dout, "dout");
        $add_attribute(transaction_view_h, npc_in, "npc_in");
        $add_attribute(transaction_view_h, enable_decode, "enable_decode");
        $end_transaction(transaction_view_h, end_time);
        $free_transaction(transaction_view_h);
    endfunction
endclass
