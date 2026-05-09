module top_module(
    input clk,
    input reset
);

wire [3:0] pc;
wire [7:0] instruction;
wire [1:0] opcode;
wire [1:0] ALU_Sel;
wire [3:0] Result;

assign opcode = instruction[7:6];

program_counter PC(
    .clk(clk),
    .reset(reset),
    .pc(pc)
);

instruction_memory IM(
    .address(pc),
    .instruction(instruction)
);

control_unit CU(
    .opcode(opcode),
    .ALU_Sel(ALU_Sel)
);

alu ALU(
    .A(4'b0011),
    .B(4'b0001),
    .ALU_Sel(ALU_Sel),
    .Result(Result)
);

endmodule
