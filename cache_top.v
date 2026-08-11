module cache_top(

    input clk,
    input reset,
    input chip_enable,
    input write_enable,
    input way_select,
    input set,
    input [3:0] tag,
    input [31:0] data_in,

    output [31:0] data_out,
    output hit,
    output miss,
    output valid

);

cache_controller CACHE(

    .clk(clk),
    .reset(reset),
    .chip_enable(chip_enable),
    .write_enable(write_enable),
    .way_select(way_select),
    .set(set),
    .tag(tag),
    .data_in(data_in),
    .data_out(data_out),
    .hit(hit),
    .miss(miss),
    .valid(valid)

);

endmodule

