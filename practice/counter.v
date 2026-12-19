module counter (
    input wire clk,
    input wire rst,
    output reg [1:0] count
);
always @(posedge clk) begin
    if (rst)
        count <= 2'd0;
    else
        count <= count + 2'd1;
end

endmodule

module tick_gen (
    input wire clk,
    input wire rst,
    input wire [3:0] period,
    output reg tick
);

reg [3:0] count;

always @(posedge clk) begin
    if (rst) begin
        count <= 4'd0;
        tick <= 1'b0;
    end
    else begin
        if (count == period - 4'd1) begin
            count <= 4'd0;
            tick <= 1'b1;
        end
        else begin
            count <= count + 4'd1;
            tick <= 1'b0;
        end
    end
end

endmodule
