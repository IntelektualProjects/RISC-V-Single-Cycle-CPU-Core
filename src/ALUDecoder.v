module ALUDecoder (
    input isALUimm,
    input [2:0] function_3_selector,
    input [6:0] function_7_selector,
    output reg [3:0] ALU_operation_code
);

localparam ALU_ADD        = 4'b0000;  
localparam ALU_SUB        = 4'b0001;  
localparam ALU_AND        = 4'b0010;  
localparam ALU_OR         = 4'b1011;  
localparam ALU_XOR        = 4'b0100;  
localparam ALU_SLT        = 4'b0101;  
localparam ALU_SLL        = 4'b0110;  
localparam ALU_SRL        = 4'b0111;  
localparam ALU_SRA        = 4'b1000;
localparam ALU_SLTU       = 4'b1001;

always @(*) begin
    case (function_3_selector)
        3'b000: begin
            if(isALUimm)
                ALU_operation_code = ALU_ADD;
            else
                ALU_operation_code = (function_7_selector == 2'h0) ? ALU_ADD : ALU_SUB;
        end
        3'b001:
            ALU_operation_code = ALU_SLL;
        3'b010: 
            ALU_operation_code = ALU_SLT;
        3'b011:
            ALU_operation_code = ALU_SLTU;
        3'b100:
            ALU_operation_code = ALU_XOR;
        3'b101:begin
            if (isALUimm)
                ALU_operation_code = (function_7_selector == 2'h0) ? ALU_SRL : ALU_SRA; // SRAI : SRLI
            else
                ALU_operation_code = (function_7_selector == 2'h0) ? ALU_SRL : ALU_SRA; // SRA : SRL
        end
        3'b110:
            ALU_operation_code = ALU_OR;
        3'b111:
            ALU_operation_code = ALU_AND;
        default: ALU_operation_code = ALU_ADD;
    endcase
end

endmodule