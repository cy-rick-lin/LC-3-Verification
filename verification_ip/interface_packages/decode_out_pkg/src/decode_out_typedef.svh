//****************LC3 Instructioin type****************
// ALU
// |----- ADD
// |        |----- Add                     [opcode_t, Dest reg, src1, 3'b0, src2]
// |        |----- Add immediate           [opcode_t, Dest reg, src1, 1'b0, imm5]
// |
// |----- AND
// |        |----- AND                     [opcode_t, Dest reg, src1, 3'b0, src2]
// |        |----- AND immediate           [opcode_t, Dest reg, src1, 1'b0, imm5]
// |
// |----- NOT                              [opcode_t, Dest reg, src1, 6'b6]

`define getImm5(IR) $signed({{11{IR[4]}},IR[4:0]})
`define getOffset6(IR) $signed({{10{IR[5]}},IR[5:0]})
`define getOffset9(IR) $signed({{7{IR[8]}},IR[8:0]})



// Inst[15:12]
typedef enum bit [3:0] {
    ADD = 4'b0001,
    AND = 4'b0101,
    BR  = 4'b0000,
    JMP = 4'b1100,
    LD  = 4'b0010,
    LDI = 4'b1010,
    LDR = 4'b0110,
    LEA = 4'b1110,
    NOT = 4'b1001,
    ST  = 4'b0011,
    STI = 4'b1011,
    STR = 4'b0111
} opcode_t;

string op_string[opcode_t] = '{
    ADD: "ADD",
    AND: "AND",
    BR: "BR",
    JMP: "JMP",
    LD: "LD",
    LDI: "LDI",
    LDR: "LDR",
    LEA: "LEA",
    NOT: "NOT",
    ST: "ST",
    STI: "STI",
    STR: "STR"
};

typedef enum bit [1:0] {
    CONTROL,
    ALU,
    MEMORY,
    PRIVILEGE
} optype_t;

// Instructioin after decoded
typedef struct packed {
    opcode_t opcode;
    optype_t optype;

    bit mod_cf;
    bit use_cf;

    bit use_dr;
    bit use_sr1;
    bit use_sr2;
    bit use_imm;

    bit[2:0] dr;
    bit[2:0] sr1;
    bit[2:0] sr2;
    bit[15:0] imm_ext;
} decoded_insn_t;

// ALU type instruction
typedef struct packed {
    opcode_t    opcode;
    logic [2:0] DR;
    logic [2:0] SR1;
    logic       is_imm;
    logic [1:0] zero2;
    logic [2:0] SR2;
} ALU_t;

// ALU immediate type instruction
typedef struct packed {
    opcode_t    opcode;
    logic [2:0] DR;
    logic [2:0] SR1;
    logic       is_imm;
    logic [4:0] imm;
} ALU_imm_t;

// NOT type instruction
typedef struct packed {
    opcode_t    opcode;
    logic [2:0] DR;
    logic [2:0] SR1;
    logic [5:0] zero6;
} ALU_NOT_t;

// MEM type instruction
typedef struct packed {
    opcode_t      opcode;
    logic [2:0]   DS_R;
    logic [8:0]   PCoffset9;
} MEM_t;

// MEM register type instruction
typedef struct packed {
    opcode_t    opcode;
    logic [2:0] DS_R;
    logic [2:0] BaseR;
    logic [5:0] PCoffset6;
} MEM_R_t;

// Branch instruction
typedef struct packed {
    opcode_t    opcode;
    logic [2:0] NZP;
    logic [8:0] PCoffset9;
} BR_t;

// Jump instruction
typedef struct packed {
    opcode_t    opcode;
    logic [2:0] zero3;
    logic [2:0] BaseR;
    logic [5:0] zero6;
} JMP_t;

// Unknown instruction
typedef struct packed {
    opcode_t     opcode;
    logic [11:0] remained_bits;
} Unknown_t;

typedef union packed {
    ALU_t       alu;
    ALU_imm_t   alu_imm;
    ALU_NOT_t   alu_not;
    MEM_t       mem;
    MEM_R_t     mem_r;
    BR_t        br;
    JMP_t       jmp;
    Unknown_t   unknown;
} LC3_Inst;

typedef struct packed {
    logic [1:0] alu_control;
    logic [1:0] pcselect1;
    logic [1:0] pcselect2;
    logic       op2select;
} E_Control_t;