module simple_tx (
    input wire clk,
    input wire tick,
    input wire rst,
    input wire send,
    input wire [7:0] data,
    output reg tx,
    output reg busy
);

    reg [9:0] shift_reg;
    reg [3:0] bit_count;

    always @(posedge clk) begin
        if (rst) begin
            tx <= 1'b1;
            shift_reg <= 10'h3FF;
            bit_count <= 4'd0;
            busy <= 1'b0;
        end

        else if (!busy) begin
            if (send) begin
                shift_reg <= {1'b1,data,1'b0};
                busy <= 1'b1;
                bit_count <= 4'd0;
            end
        end
        else if (busy && tick) begin
            if (bit_count == 4'd10)
                busy <= 1'b0;
            else begin
                tx <= shift_reg[0];
                shift_reg <= {1'b1,shift_reg[9:1]};
                bit_count <= bit_count + 4'd1;
            end
        end
    end

endmodule
