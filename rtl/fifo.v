module fifo #(
    parameter integer WIDTH = 8,
    parameter integer DEPTH = 16,
    parameter integer ADDR_W = 4
) (
    input wire clk,
    input wire rst,
    input wire flush,
    input wire wr_en,
    input wire rd_en,
    input wire [WIDTH-1:0] din,
    output wire [WIDTH-1:0] dout,
    output wire full,
    output wire empty,
    output reg [ADDR_W:0] count
);
    reg [WIDTH-1:0] mem [0:DEPTH-1]; // verilog_lint: waive unpacked-dimensions-range-ordering
    reg [ADDR_W-1:0] rd_ptr, wr_ptr;
    wire do_wr,do_rd;

    assign empty = (count == 0);
    assign full = (count == DEPTH);
    assign dout = mem[rd_ptr];
    assign do_wr = (wr_en && (count != DEPTH));
    assign do_rd = (rd_en && (count != 0));

    always @(posedge clk) begin
        if (rst || flush) begin
            wr_ptr <= 0;
            rd_ptr <= 0;
            count <= 0;
        end
        else begin
            if (do_wr) begin
                mem[wr_ptr] <= din;
                wr_ptr <= wr_ptr + 1;
            end
            if (do_rd)
                rd_ptr <= rd_ptr + 1;
            case ({do_wr,do_rd})
                2'b01: count <= count - 1;
                2'b10: count <= count + 1;
                default: count <= count;
            endcase
        end
    end

endmodule
