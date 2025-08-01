module SignExtender (
    input [31:0] instruction,
    output reg [31:0] imm_out
);
    always @(*) begin
        case (instruction[6:0])
        // I-type instruction format (ALU immediate math, Load, JALR)
            7'b0010011, 7'b0000011, 7'b1100111: 
                imm_out = {{21{instruction[31]}}, instruction[30:20]};
        // S-type instruction format (Store)
            7'b0100011: 
                imm_out = {{21{instruction[31]}}, instruction[30:25], instruction[11:7]};
        // B-type instruction format (Branches)
            7'b1100011: 
                imm_out = {{20{instruction[31]}}, instruction[7], instruction[30:25], instruction[11:8], 1'b0};
        // J-type instruction format (JAL)
            7'b1101111: 
                imm_out = {{12{instruction[31]}}, instruction[19:12],instruction[20],instruction[30:21],1'b0};
        // U-type instruction format (LUI and AUIPC)
            7'b0110111, 7'b0010111: 
                imm_out = {instruction[31], instruction[30:20], instruction[19:12], {12{1'b0}}};
            default: 
                imm_out = 32'b0;
        endcase
    end

endmodule