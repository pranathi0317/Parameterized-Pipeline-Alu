module tb_pipelined_alu;

reg clk;
reg rst;
reg [7:0] A;
reg [7:0] B;
reg [2:0] opcode;

wire [7:0] result;

pipelined_alu #(.WIDTH(8)) uut (
    .clk(clk),
    .rst(rst),
    .A(A),
    .B(B),
    .opcode(opcode),
    .result(result)
);

always #5 clk = ~clk;

initial
begin

clk = 0;
rst = 1;

#10 rst = 0;

// ADD
A = 8'd10; B = 8'd5; opcode = 3'b000;
#10;

// SUB
A = 8'd15; B = 8'd4; opcode = 3'b001;
#10;

// AND
A = 8'd12; B = 8'd10; opcode = 3'b010;
#10;

// OR
A = 8'd9; B = 8'd6; opcode = 3'b011;
#10;

// XOR
A = 8'd7; B = 8'd3; opcode = 3'b100;
#10;

// NOT
A=8'b10100111; opcode = 3'b101;
#10;

//SHIFT LEFT
A=8'd12; opcode = 3'b110;
#10;

//SHIFT RIGHT
A=8'd12; opcode = 3'b111;

#30;

$finish;

end
endmodule