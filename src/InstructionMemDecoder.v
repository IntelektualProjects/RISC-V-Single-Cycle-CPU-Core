module InstructionMemDecoder (
    input [31:0] instruction,
    output [2:0] function3_select,
    output [6:0] function7_selector,
    output [4:0] rd,
    output isLoad,
    output isALUimm,
    output isStore,
    output isALUreg,
    output isSystem,
    output isJAL,
    output isJALR,
    output isLUI,
    output isAUIPC,
    output isBranch,
    output isALU
);

    assign rd = instruction[11:7];

    // first 2 bits of instruction are always 11
    wire [6:0] opcode = instruction[6:0];
    
    // function-3 operation selector
    assign function3_select = instruction[14:12];
    // function-7 operation selector
    assign function7_selector = instruction[31:25];

    assign isLoad    = (opcode == 7'b0000011);
    assign isStore   = (opcode == 7'b0100011);

    assign isSystem  = (opcode == 7'b1110011);
    assign isLUI     = (opcode == 7'b0110111);
    assign isAUIPC   = (opcode == 7'b0010111);

    assign isJAL     = (opcode == 7'b1101111);
    assign isJALR    = (opcode == 7'b1100111);
    assign isBranch  = (opcode == 7'b1100011);

    assign isALUimm  = (opcode == 7'b0010011);
    assign isALUreg  = (opcode == 7'b0110011);
    assign isALU     = isALUimm | isALUreg;
endmodule