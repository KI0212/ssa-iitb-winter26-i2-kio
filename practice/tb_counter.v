`timescale 1ns/1ps

module tb_counter;
    reg clk=0;
    reg rst=1;
    wire [1:0] count;

    always #5 clk = ~clk;

    counter dut (
        .clk (clk),
        .rst (rst),
        .count (count)
    );

    initial begin
        repeat (2) @(posedge clk);
        #1;
        $display("t=%0d ns | rst=%b | count=%0d (after reset)",$time,rst,count);
        rst=0;

        repeat (6) begin
            @(posedge clk);
            #1;
            $display("t=%0d ns | rst=%b | count=%0d", $time, rst, count);
        end

        $finish;
    end
endmodule
