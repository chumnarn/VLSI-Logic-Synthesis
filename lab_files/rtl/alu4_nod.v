// alu4_nod.v — เวอร์ชันที่ case ไม่มี default (เกิด latch) ใช้เปรียบเทียบในแลป 2
`timescale 1ns/1ps
module alu4_nod (
    input  wire       clk, input wire rst_n, input wire en,
    input  wire [1:0] op, input wire [3:0] a, b,
    output reg  [3:0] y, output reg zero, output reg carry
);
    reg [5:0] t;
    always @(*) begin
        case (op)
            2'b00:   t = {2'b00, a} + {2'b00, b};
            2'b01:   t = {2'b00, a} - {2'b00, b};
            2'b10:   t = {2'b00, (a & b)};
            // ไม่มี default -> เกิด latch
        endcase
    end
    always @(posedge clk) begin
        if (!rst_n) begin y <= 4'h0; zero <= 1'b1; carry <= 1'b0; end
        else if (en) begin y <= t[3:0]; zero <= (t[3:0] == 4'h0); carry <= t[4]; end
    end
endmodule
