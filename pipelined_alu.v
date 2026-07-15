module pipelined_alu #(parameter WIDTH = 8)(
    input clk,
    input rst,
    input [WIDTH-1:0] A,
    input [WIDTH-1:0] B,
    input [2:0] opcode,
    output reg [7:0] result
);

// Pipeline registers
reg [WIDTH-1:0] A_reg, B_reg;
reg [2:0] opcode_reg;
reg [WIDTH-1:0] alu_result;

// Stage 1 : Input Register Stage
always @(posedge clk or posedge rst)
begin
    if(rst) begin
        A_reg <= 0;
        B_reg <= 0;
        opcode_reg <= 0;
    end
    else begin
        A_reg <= A;
        B_reg <= B;
        opcode_reg <= opcode;
    end
end


// Stage 2 : ALU Execution Stage
always @(posedge clk or posedge rst)
begin
    if(rst)
        alu_result <= 0;
    else begin
        case(opcode_reg)

            3'b000: alu_result <= A_reg + B_reg;   // ADD
            3'b001: alu_result <= A_reg - B_reg;   // SUB
            3'b010: alu_result <= A_reg & B_reg;   // AND
            3'b011: alu_result <= A_reg | B_reg;   // OR
            3'b100: alu_result <= A_reg ^ B_reg;   // XOR
            3'b101: alu_result <= ~A_reg;          // NOT
            3'b110: alu_result <= A_reg << 1;      // SHIFT LEFT
            3'b111: alu_result <= A_reg >> 1;      // SHIFT RIGHT

            default: alu_result <= 0;

        endcase
    end
end


// Stage 3 : Output Register Stage
always @(posedge clk or posedge rst)
begin
    if(rst)
        result <= 0;
    else
        result <= alu_result;
end

endmodule
