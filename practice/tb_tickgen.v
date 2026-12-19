`timescale 1ns/1ps

module tb_tickgen;
    reg clk=0;
    reg rst=1;
    reg [3:0] period = 4'd4;
    wire tick;

    always #5 clk = ~clk;

    tickgen dut (
        .clk (clk),
        .rst (rst),
        .period (period),
        .tick (tick)
    );

    initial begin
        repeat (2) @(posedge clk);
        #1;
        $display("t=%0d ns | rst=%b | count=%0d (after reset)",$time,rst,tick);
        rst=0;

        repeat (12) begin
            @(posedge clk);
            #1;
            $display("t=%0d ns | rst=%b | count=%0d", $time, rst, tick);
        end

        $finish;
    end
endmodule
