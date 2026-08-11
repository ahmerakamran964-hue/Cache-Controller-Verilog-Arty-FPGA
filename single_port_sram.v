module single_port_sram #(parameter WIDTH=37, DEPTH=2)
(
    input clk,
    input chip_enable,
    input write_enable,
    input address,
    input [WIDTH-1:0] data_in,
    output reg [WIDTH-1:0] data_out
);

reg [WIDTH-1:0] memory [0:DEPTH-1];

always @(posedge clk)
begin
    if(chip_enable)
    begin
        if(write_enable)
            memory[address] <= data_in;

        data_out <= memory[address];
    end
end

endmodule



