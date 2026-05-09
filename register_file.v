module register_file(
    input clk,
    input [3:0] data_in,
    input [1:0] addr,
    output [3:0] data_out
);

reg [3:0] regfile [3:0];

always @(posedge clk)
begin
    regfile[addr] <= data_in;
end

assign data_out = regfile[addr];

endmodule
