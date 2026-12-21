module baud_gen (
    input wire clk,
    input wire rst,
    input wire [15:0] divisor,
    output reg tick_16x
);
    reg [15:0] count;
    always @(posedge clk) begin
        if (rst) begin
            count <= 16'd0;
            tick_16x <= 1'b0;
        end
        else begin
            if (divisor == 16'd0) begin
                tick_16x <= 1'b0;
                count <= 16'd0;
            end
            else begin
                if (count >= divisor - 16'd1) begin
                    count <= 16'd0;
                    tick_16x <= 1'b1;
                end
                else begin
                    count <= count + 16'd1;
                    tick_16x <= 1'b0;
                end
            end
        end
    end
endmodule
