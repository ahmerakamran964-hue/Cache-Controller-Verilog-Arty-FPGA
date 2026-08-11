module cache_controller(

    input clk,
    input reset,
    input chip_enable,
    input write_enable,
    input way_select,
    input set,
    input [3:0] tag,
    input [31:0] data_in,

    output reg [31:0] data_out,
    output reg hit,
    output reg miss,
    output reg valid

);

wire [36:0] way0_out;
wire [36:0] way1_out;

reg [36:0] way0_in;
reg [36:0] way1_in;

single_port_sram WAY0(

    .clk(clk),
    .chip_enable(chip_enable),
    .write_enable(write_enable && (way_select==0)),
    .address(set),
    .data_in(way0_in),
    .data_out(way0_out)

);

single_port_sram WAY1(

    .clk(clk),
    .chip_enable(chip_enable),
    .write_enable(write_enable && (way_select==1)),
    .address(set),
    .data_in(way1_in),
    .data_out(way1_out)

);

always @(*)
begin

    way0_in = {1'b1,tag,data_in};
    way1_in = {1'b1,tag,data_in};

end

always @(posedge clk)
begin

    if(reset)
    begin
        data_out <= 32'd0;
        hit <= 0;
        miss <= 0;
        valid <= 0;
    end

    else if(chip_enable)
    begin

        if(write_enable)
        begin

            hit <= 0;
            miss <= 0;
            valid <= 0;

        end

        else
        begin

            if(way0_out[36] && (way0_out[35:32]==tag))
            begin

                data_out <= way0_out[31:0];
                hit <= 1;
                miss <= 0;
                valid <= 1;

            end

            else if(way1_out[36] && (way1_out[35:32]==tag))
            begin

                data_out <= way1_out[31:0];
                hit <= 1;
                miss <= 0;
                valid <= 1;

            end

            else
            begin

                data_out <= 32'd0;
                hit <= 0;
                miss <= 1;
                valid <= 0;

            end

        end

    end

    else
    begin

        hit <= 0;
        miss <= 0;
        valid <= 0;

    end

end

endmodule



