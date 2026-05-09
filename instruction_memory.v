module instruction_memory(
    input [3:0] address,
    output reg [7:0] instruction
);

always @(*)
begin
    case(address)

    4'b0000: instruction = 8'b00000011;
    4'b0001: instruction = 8'b01000101;
    4'b0010: instruction = 8'b10000110;
    4'b0011: instruction = 8'b11000111;

    default: instruction = 8'b00000000;

    endcase
end

endmodule
