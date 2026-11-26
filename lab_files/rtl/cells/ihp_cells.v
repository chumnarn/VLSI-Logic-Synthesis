// ============================================================
// โมเดลเซลล์เชิงหน้าที่ สร้างอัตโนมัติจาก Liberty
// แหล่งที่มา: sg13g2_stdcell_typ_1p20V_25C.lib
// ใช้เพื่อ gate-level simulation เท่านั้น (ไม่มีค่า delay จริง)
// ============================================================
`timescale 1ns/1ps

module sg13g2_a21o_1 (A1, A2, B1, X);
  input  A1, A2, B1;
  output X;
  assign X = ((A1&A2)|B1);
endmodule

module sg13g2_a21o_2 (A1, A2, B1, X);
  input  A1, A2, B1;
  output X;
  assign X = ((A1&A2)|B1);
endmodule

module sg13g2_a21oi_1 (A1, A2, B1, Y);
  input  A1, A2, B1;
  output Y;
  assign Y = ~((A1&A2)|B1);
endmodule

module sg13g2_a21oi_2 (A1, A2, B1, Y);
  input  A1, A2, B1;
  output Y;
  assign Y = ~((A1&A2)|B1);
endmodule

module sg13g2_a221oi_1 (A1, A2, B1, B2, C1, Y);
  input  A1, A2, B1, B2, C1;
  output Y;
  assign Y = ~((A1&A2)|(B1&B2)|C1);
endmodule

module sg13g2_a22oi_1 (A1, A2, B1, B2, Y);
  input  A1, A2, B1, B2;
  output Y;
  assign Y = ~((A1&A2)|(B1&B2));
endmodule

module sg13g2_and2_1 (A, B, X);
  input  A, B;
  output X;
  assign X = (A&B);
endmodule

module sg13g2_and2_2 (A, B, X);
  input  A, B;
  output X;
  assign X = (A&B);
endmodule

module sg13g2_and3_1 (A, B, C, X);
  input  A, B, C;
  output X;
  assign X = (A&B&C);
endmodule

module sg13g2_and3_2 (A, B, C, X);
  input  A, B, C;
  output X;
  assign X = (A&B&C);
endmodule

module sg13g2_and4_1 (A, B, C, D, X);
  input  A, B, C, D;
  output X;
  assign X = (A&B&C&D);
endmodule

module sg13g2_and4_2 (A, B, C, D, X);
  input  A, B, C, D;
  output X;
  assign X = (A&B&C&D);
endmodule

module sg13g2_buf_1 (A, X);
  input  A;
  output X;
  assign X = A;
endmodule

module sg13g2_buf_16 (A, X);
  input  A;
  output X;
  assign X = A;
endmodule

module sg13g2_buf_2 (A, X);
  input  A;
  output X;
  assign X = A;
endmodule

module sg13g2_buf_4 (A, X);
  input  A;
  output X;
  assign X = A;
endmodule

module sg13g2_buf_8 (A, X);
  input  A;
  output X;
  assign X = A;
endmodule

module sg13g2_dfrbp_1 (CLK, D, RESET_B, Q, Q_N);
  input  CLK, D, RESET_B;
  output reg  Q;
  output wire Q_N;
  assign Q_N = ~Q;
  always @(posedge CLK) begin
    if (RESET_B == 1'b0) Q <= 1'b0;
    else Q <= D;
  end
endmodule

module sg13g2_dfrbp_2 (CLK, D, RESET_B, Q, Q_N);
  input  CLK, D, RESET_B;
  output reg  Q;
  output wire Q_N;
  assign Q_N = ~Q;
  always @(posedge CLK) begin
    if (RESET_B == 1'b0) Q <= 1'b0;
    else Q <= D;
  end
endmodule

module sg13g2_dfrbpq_1 (CLK, D, RESET_B, Q);
  input  CLK, D, RESET_B;
  output reg  Q;
  always @(posedge CLK) begin
    if (RESET_B == 1'b0) Q <= 1'b0;
    else Q <= D;
  end
endmodule

module sg13g2_dfrbpq_2 (CLK, D, RESET_B, Q);
  input  CLK, D, RESET_B;
  output reg  Q;
  always @(posedge CLK) begin
    if (RESET_B == 1'b0) Q <= 1'b0;
    else Q <= D;
  end
endmodule

module sg13g2_dlhq_1 (D, GATE, Q);
  input  D, GATE;
  output reg  Q;
  always @* begin
    if (GATE) Q <= D;
  end
endmodule

module sg13g2_dlhr_1 (D, GATE, RESET_B, Q, Q_N);
  input  D, GATE, RESET_B;
  output reg  Q;
  output wire Q_N;
  assign Q_N = ~Q;
  always @* begin
    if (RESET_B == 1'b1) Q <= 1'b0;
    else
    if (GATE) Q <= D;
  end
endmodule

module sg13g2_dlhrq_1 (D, GATE, RESET_B, Q);
  input  D, GATE, RESET_B;
  output reg  Q;
  always @* begin
    if (RESET_B == 1'b1) Q <= 1'b0;
    else
    if (GATE) Q <= D;
  end
endmodule

module sg13g2_dllr_1 (D, GATE_N, RESET_B, Q, Q_N);
  input  D, GATE_N, RESET_B;
  output reg  Q;
  output wire Q_N;
  assign Q_N = ~Q;
  always @* begin
    if (RESET_B == 1'b1) Q <= 1'b0;
    else
    if (GATE_N) Q <= D;
  end
endmodule

module sg13g2_dllrq_1 (D, GATE_N, RESET_B, Q);
  input  D, GATE_N, RESET_B;
  output reg  Q;
  always @* begin
    if (RESET_B == 1'b1) Q <= 1'b0;
    else
    if (GATE_N) Q <= D;
  end
endmodule

module sg13g2_dlygate4sd1_1 (A, X);
  input  A;
  output X;
  assign X = A;
endmodule

module sg13g2_dlygate4sd2_1 (A, X);
  input  A;
  output X;
  assign X = A;
endmodule

module sg13g2_dlygate4sd3_1 (A, X);
  input  A;
  output X;
  assign X = A;
endmodule

module sg13g2_ebufn_2 (A, TE_B, Z);
  input  A, TE_B;
  output Z;
  assign Z = A;
endmodule

module sg13g2_ebufn_4 (A, TE_B, Z);
  input  A, TE_B;
  output Z;
  assign Z = A;
endmodule

module sg13g2_ebufn_8 (A, TE_B, Z);
  input  A, TE_B;
  output Z;
  assign Z = A;
endmodule

module sg13g2_einvn_2 (A, TE_B, Z);
  input  A, TE_B;
  output Z;
  assign Z = ~(A);
endmodule

module sg13g2_einvn_4 (A, TE_B, Z);
  input  A, TE_B;
  output Z;
  assign Z = ~(A);
endmodule

module sg13g2_einvn_8 (A, TE_B, Z);
  input  A, TE_B;
  output Z;
  assign Z = ~(A);
endmodule

module sg13g2_inv_1 (A, Y);
  input  A;
  output Y;
  assign Y = ~(A);
endmodule

module sg13g2_inv_16 (A, Y);
  input  A;
  output Y;
  assign Y = ~(A);
endmodule

module sg13g2_inv_2 (A, Y);
  input  A;
  output Y;
  assign Y = ~(A);
endmodule

module sg13g2_inv_4 (A, Y);
  input  A;
  output Y;
  assign Y = ~(A);
endmodule

module sg13g2_inv_8 (A, Y);
  input  A;
  output Y;
  assign Y = ~(A);
endmodule

module sg13g2_mux2_1 (A0, A1, S, X);
  input  A0, A1, S;
  output X;
  assign X = (~S&A0)|(S&A1);
endmodule

module sg13g2_mux2_2 (A0, A1, S, X);
  input  A0, A1, S;
  output X;
  assign X = (~S&A0)|(S&A1);
endmodule

module sg13g2_mux4_1 (A0, A1, A2, A3, S0, S1, X);
  input  A0, A1, A2, A3, S0, S1;
  output X;
  assign X = (A0&(~S0&~S1))|(A1&(S0&~S1))|(A2&(~S0&S1))|(A3&(S0&S1));
endmodule

module sg13g2_nand2_1 (A, B, Y);
  input  A, B;
  output Y;
  assign Y = ~(A&B);
endmodule

module sg13g2_nand2_2 (A, B, Y);
  input  A, B;
  output Y;
  assign Y = ~(A&B);
endmodule

module sg13g2_nand2b_1 (A_N, B, Y);
  input  A_N, B;
  output Y;
  assign Y = ~(~A_N&B);
endmodule

module sg13g2_nand2b_2 (A_N, B, Y);
  input  A_N, B;
  output Y;
  assign Y = ~(~A_N&B);
endmodule

module sg13g2_nand3_1 (A, B, C, Y);
  input  A, B, C;
  output Y;
  assign Y = ~(A&B&C);
endmodule

module sg13g2_nand3b_1 (A_N, B, C, Y);
  input  A_N, B, C;
  output Y;
  assign Y = ~(~A_N&B&C);
endmodule

module sg13g2_nand4_1 (A, B, C, D, Y);
  input  A, B, C, D;
  output Y;
  assign Y = ~(A&B&C&D);
endmodule

module sg13g2_nor2_1 (A, B, Y);
  input  A, B;
  output Y;
  assign Y = ~(A|B);
endmodule

module sg13g2_nor2_2 (A, B, Y);
  input  A, B;
  output Y;
  assign Y = ~(A|B);
endmodule

module sg13g2_nor2b_1 (A, B_N, Y);
  input  A, B_N;
  output Y;
  assign Y = ~(A|~B_N);
endmodule

module sg13g2_nor2b_2 (A, B_N, Y);
  input  A, B_N;
  output Y;
  assign Y = ~(A|~B_N);
endmodule

module sg13g2_nor3_1 (A, B, C, Y);
  input  A, B, C;
  output Y;
  assign Y = ~(A|B|C);
endmodule

module sg13g2_nor3_2 (A, B, C, Y);
  input  A, B, C;
  output Y;
  assign Y = ~(A|B|C);
endmodule

module sg13g2_nor4_1 (A, B, C, D, Y);
  input  A, B, C, D;
  output Y;
  assign Y = ~(A|B|C|D);
endmodule

module sg13g2_nor4_2 (A, B, C, D, Y);
  input  A, B, C, D;
  output Y;
  assign Y = ~(A|B|C|D);
endmodule

module sg13g2_o21ai_1 (A1, A2, B1, Y);
  input  A1, A2, B1;
  output Y;
  assign Y = ~((A1|A2)&B1);
endmodule

module sg13g2_or2_1 (A, B, X);
  input  A, B;
  output X;
  assign X = (A|B);
endmodule

module sg13g2_or2_2 (A, B, X);
  input  A, B;
  output X;
  assign X = (A|B);
endmodule

module sg13g2_or3_1 (A, B, C, X);
  input  A, B, C;
  output X;
  assign X = (A|B|C);
endmodule

module sg13g2_or3_2 (A, B, C, X);
  input  A, B, C;
  output X;
  assign X = (A|B|C);
endmodule

module sg13g2_or4_1 (A, B, C, D, X);
  input  A, B, C, D;
  output X;
  assign X = (A|B|C|D);
endmodule

module sg13g2_or4_2 (A, B, C, D, X);
  input  A, B, C, D;
  output X;
  assign X = (A|B|C|D);
endmodule

module sg13g2_sdfbbp_1 (CLK, D, RESET_B, SCD, SCE, SET_B, Q, Q_N);
  input  CLK, D, RESET_B, SCD, SCE, SET_B;
  output reg  Q;
  output wire Q_N;
  assign Q_N = ~Q;
  always @(posedge CLK) begin
    if (RESET_B == 1'b0) begin
      Q <= 1'b0;
    end else if (SET_B == 1'b0) begin
      Q <= 1'b1;
    end else begin
      Q <= (SCE&SCD)|(~SCE&D);
    end
  end
endmodule

module sg13g2_sdfrbp_1 (CLK, D, RESET_B, SCD, SCE, Q, Q_N);
  input  CLK, D, RESET_B, SCD, SCE;
  output reg  Q;
  output wire Q_N;
  assign Q_N = ~Q;
  always @(posedge CLK) begin
    if (RESET_B == 1'b0) Q <= 1'b0;
    else Q <= (SCE&SCD)|(~SCE&D);
  end
endmodule

module sg13g2_sdfrbp_2 (CLK, D, RESET_B, SCD, SCE, Q, Q_N);
  input  CLK, D, RESET_B, SCD, SCE;
  output reg  Q;
  output wire Q_N;
  assign Q_N = ~Q;
  always @(posedge CLK) begin
    if (RESET_B == 1'b0) Q <= 1'b0;
    else Q <= (SCE&SCD)|(~SCE&D);
  end
endmodule

module sg13g2_sdfrbpq_1 (CLK, D, RESET_B, SCD, SCE, Q);
  input  CLK, D, RESET_B, SCD, SCE;
  output reg  Q;
  always @(posedge CLK) begin
    if (RESET_B == 1'b0) Q <= 1'b0;
    else Q <= (SCE&SCD)|(~SCE&D);
  end
endmodule

module sg13g2_sdfrbpq_2 (CLK, D, RESET_B, SCD, SCE, Q);
  input  CLK, D, RESET_B, SCD, SCE;
  output reg  Q;
  always @(posedge CLK) begin
    if (RESET_B == 1'b0) Q <= 1'b0;
    else Q <= (SCE&SCD)|(~SCE&D);
  end
endmodule

module sg13g2_tiehi (L_HI);
  output L_HI;
  assign L_HI = 1'b1;
endmodule

module sg13g2_tielo (L_LO);
  output L_LO;
  assign L_LO = 1'b0;
endmodule

module sg13g2_xnor2_1 (A, B, Y);
  input  A, B;
  output Y;
  assign Y = ~(A^B);
endmodule

module sg13g2_xor2_1 (A, B, X);
  input  A, B;
  output X;
  assign X = (A^B);
endmodule

