// ============================================================================
// Lab 3/4 — alu4 : หน่วยคำนวณ 4 บิต (บวก ลบ AND OR) พร้อมรีจิสเตอร์ผลลัพธ์
// ใช้สาธิต path ข้าม register (reg-to-reg) สำหรับการวิเคราะห์ timing
// ============================================================================
`timescale 1ns/1ps

module alu4 (
    input  wire       clk,
    input  wire       rst_n,
    input  wire       en,
    input  wire [1:0] op,
    input  wire [3:0] a,
    input  wire [3:0] b,
    output reg  [3:0] y,
    output reg        zero,
    output reg        carry
);
    reg [5:0] t;

    always @(*) begin
        case (op)
            2'b00:   t = {2'b00, a} + {2'b00, b};    // ADD
            2'b01:   t = {2'b00, a} - {2'b00, b};    // SUB
            2'b10:   t = {2'b00, (a & b)};          // AND
            default: t = {2'b00, (a | b)};          // OR
        endcase
    end

    always @(posedge clk) begin
        if (!rst_n) begin
            y <= 4'h0; zero <= 1'b1; carry <= 1'b0;
        end else if (en) begin
            y     <= t[3:0];
            zero  <= (t[3:0] == 4'h0);
            carry <= t[4];
        end
    end
endmodule
