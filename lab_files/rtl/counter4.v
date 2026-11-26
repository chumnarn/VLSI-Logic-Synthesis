// ============================================================================
// Lab 1 — counter4 : ตัวนับ 4 บิต นับขึ้น/ลง พร้อมสัญญาณ enable
// ใช้เป็นตัวอย่างเล็กที่สุดสำหรับการสังเคราะห์ครั้งแรก
// ============================================================================
`timescale 1ns/1ps

module counter4 (
    input  wire       clk,
    input  wire       rst_n,   // reset แบบ synchronous, active-low
    input  wire       en,
    input  wire       up,      // 1 = นับขึ้น, 0 = นับลง
    output reg  [3:0] count,
    output wire       carry    // สัญญาณว่าจะล้นเมื่อนับขึ้นถึง 15
);
    assign carry = up & (count == 4'hF);

    always @(posedge clk) begin
        if (!rst_n)      count <= 4'h0;
        else if (en)     count <= up ? (count + 4'h1) : (count - 4'h1);
    end
endmodule
