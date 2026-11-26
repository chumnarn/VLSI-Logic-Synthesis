// ============================================================================
// Lab 4/5 — mult8 : ตัวคูณ 8x8 bit แบบกระบวนการ (structural) จากวงจรบวก
// ใช้สาธิต "critical path ยาว" เพื่อเรียนรู้การปิด timing
// ============================================================================
`timescale 1ns/1ps

module mult8 (
    input  wire [7:0] a,
    input  wire [7:0] b,
    input  wire       clk,
    output reg  [15:0] p
);
    wire [15:0] pp;                       // partial products
    assign pp[0] = {8'b0,   a[0] & b[0]};
    assign pp[1] = {7'b0,   a[1] & b[0]};
    assign pp[2] = {7'b0,   a[0] & b[1]};
    assign pp[3] = {6'b0,   a[1] & b[1]};
    assign pp[4] = {6'b0,   a[2] & b[0]};
    assign pp[5] = {5'b0,   a[2] & b[1]};
    assign pp[6] = {5'b0,   a[1] & b[2]};
    assign pp[7] = {4'b0,   a[3] & b[0]};
    assign pp[8] = {4'b0,   a[2] & b[2]};
    assign pp[9] = {3'b0,   a[3] & b[1]};
    assign pp[10]= {3'b0,   a[1] & b[3]};
    assign pp[11]= {2'b0,   a[3] & b[2]};
    assign pp[12]= {2'b0,   a[2] & b[3]};
    assign pp[13]= {1'b0,   a[3] & b[3]};

    // นับสองเลข 16 บิตแบบ ripple (โครงสร้างที่ตั้งใจทำให้ path ยาว)
    wire [15:0] s0 = pp;
    wire [15:0] s1 = s0 + {15'b0, pp[1]};
    wire [15:0] s2 = s1 + {14'b0, pp[2]};
    wire [15:0] s3 = s2 + {14'b0, pp[3]};
    wire [15:0] s4 = s3 + {13'b0, pp[4]};
    wire [15:0] s5 = s4 + {13'b0, pp[5]};
    wire [15:0] s6 = s5 + {12'b0, pp[6]};
    wire [15:0] s7 = s6 + {12'b0, pp[7]};
    wire [15:0] s8 = s7 + {11'b0, pp[8]};
    wire [15:0] s9 = s8 + {11'b0, pp[9]};
    wire [15:0] s10= s9 + {10'b0, pp[10]};
    wire [15:0] s11= s10 + {10'b0, pp[11]};
    wire [15:0] s12= s11 + {9'b0,  pp[12]};
    wire [15:0] s13= s12 + {9'b0,  pp[13]};
    wire [15:0] s14= s13 + {8'b0,  pp[14]};
    wire [15:0] s15= s14 + {8'b0,  pp[15]};

    always @(posedge clk) p <= s15;
endmodule
