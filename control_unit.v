module control_unit(
    input [1:0] opcode,
    output reg [1:0] ALU_Sel
);

always @(*)
begin
    case(opcode)

    2'b00: ALU_Sel = 2'b00;
    2'b01: ALU_Sel = 2'b01;
    2'b10: ALU_Sel = 2'b10;
    2'b11: ALU_Sel = 2'b11;

    endcase
end

endmodule
