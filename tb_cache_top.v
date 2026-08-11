module tb_cache_top;

reg clk;
reg reset;
reg chip_enable;
reg write_enable;
reg way_select;
reg set;
reg [3:0] tag;
reg [31:0] data_in;

wire [31:0] data_out;
wire hit;
wire miss;
wire valid;

cache_top uut(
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

always #5 clk = ~clk;

initial
begin
    clk = 0;
    reset = 1;
    chip_enable = 0;
    write_enable = 0;
    way_select = 0;
    set = 0;
    tag = 4'b0000;
    data_in = 32'd0;

    #20;

    reset = 0;
    chip_enable = 1;

    write_enable = 1;
    way_select = 0;
    set = 0;
    tag = 4'b0001;
    data_in = 32'h11111111;

    #10;

    write_enable = 0;

    #20;

    tag = 4'b0010;

    #20;

    write_enable = 1;
    way_select = 1;
    set = 1;
    tag = 4'b0101;
    data_in = 32'hAAAAAAAA;

    #10;

    write_enable = 0;

    #20;

    tag = 4'b1111;

    #20;

    chip_enable = 0;

    #10;

    #20;

    $finish;

end

endmodule






