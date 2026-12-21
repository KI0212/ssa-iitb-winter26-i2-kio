`timescale  1ns/1ps

module tb_simple_tx;
    reg clk = 1'b0;
    reg rst = 1'b1;
    reg [3:0] period = 4'd4;
    reg  send = 1'b0;
    reg [7:0] data = 8'h00;

    wire tick;
    wire tx;
    wire busy;

    always #5 clk = ~clk;

    tickgen u_tick(
        .clk (clk),
        .rst (rst),
        .period (period),
        .tick (tick)
    );

simple_tx dut (
        .clk  (clk),
        .rst  (rst),
        .tick (tick),
        .send (send),
        .data (data),
        .tx   (tx),
        .busy (busy)
    );

always @(posedge clk) begin
        if (busy && tick) begin
            #1;
            $display("t=%0d ns | bit_count=%2d | tx=%b | busy=%b", $time, dut.bit_count, tx, busy);
        end
    end

    initial begin
        repeat (2) @(posedge clk);
        @(negedge clk);
        rst = 1'b0;

        @(negedge clk);
        data = 8'h41;
        send = 1'b1;
        @(negedge clk);
        send = 1'b0;
        data = 8'h00;

        wait (busy == 1'b1);
        wait (busy == 1'b0);

        repeat (4) @(posedge clk);
        $finish;
    end

endmodule
