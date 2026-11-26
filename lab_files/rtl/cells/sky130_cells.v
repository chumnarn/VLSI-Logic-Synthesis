// ============================================================
// โมเดลเซลล์เชิงหน้าที่ สร้างอัตโนมัติจาก Liberty
// แหล่งที่มา: sky130_fd_sc_hd__tt_025C_1v80.lib
// ใช้เพื่อ gate-level simulation เท่านั้น (ไม่มีค่า delay จริง)
// ============================================================
`timescale 1ns/1ps

module sky130_fd_sc_hd__a2111o_1 (A1, A2, B1, C1, D1, X);
  input  A1, A2, B1, C1, D1;
  output X;
  assign X = (A1&A2)|(B1)|(C1)|(D1);
endmodule

module sky130_fd_sc_hd__a2111o_2 (A1, A2, B1, C1, D1, X);
  input  A1, A2, B1, C1, D1;
  output X;
  assign X = (A1&A2)|(B1)|(C1)|(D1);
endmodule

module sky130_fd_sc_hd__a2111o_4 (A1, A2, B1, C1, D1, X);
  input  A1, A2, B1, C1, D1;
  output X;
  assign X = (A1&A2)|(B1)|(C1)|(D1);
endmodule

module sky130_fd_sc_hd__a2111oi_0 (A1, A2, B1, C1, D1, Y);
  input  A1, A2, B1, C1, D1;
  output Y;
  assign Y = (~A1&~B1&~C1&~D1)|(~A2&~B1&~C1&~D1);
endmodule

module sky130_fd_sc_hd__a2111oi_1 (A1, A2, B1, C1, D1, Y);
  input  A1, A2, B1, C1, D1;
  output Y;
  assign Y = (~A1&~B1&~C1&~D1)|(~A2&~B1&~C1&~D1);
endmodule

module sky130_fd_sc_hd__a2111oi_2 (A1, A2, B1, C1, D1, Y);
  input  A1, A2, B1, C1, D1;
  output Y;
  assign Y = (~A1&~B1&~C1&~D1)|(~A2&~B1&~C1&~D1);
endmodule

module sky130_fd_sc_hd__a2111oi_4 (A1, A2, B1, C1, D1, Y);
  input  A1, A2, B1, C1, D1;
  output Y;
  assign Y = (~A1&~B1&~C1&~D1)|(~A2&~B1&~C1&~D1);
endmodule

module sky130_fd_sc_hd__a211o_1 (A1, A2, B1, C1, X);
  input  A1, A2, B1, C1;
  output X;
  assign X = (A1&A2)|(B1)|(C1);
endmodule

module sky130_fd_sc_hd__a211o_2 (A1, A2, B1, C1, X);
  input  A1, A2, B1, C1;
  output X;
  assign X = (A1&A2)|(B1)|(C1);
endmodule

module sky130_fd_sc_hd__a211o_4 (A1, A2, B1, C1, X);
  input  A1, A2, B1, C1;
  output X;
  assign X = (A1&A2)|(B1)|(C1);
endmodule

module sky130_fd_sc_hd__a211oi_1 (A1, A2, B1, C1, Y);
  input  A1, A2, B1, C1;
  output Y;
  assign Y = (~A1&~B1&~C1)|(~A2&~B1&~C1);
endmodule

module sky130_fd_sc_hd__a211oi_2 (A1, A2, B1, C1, Y);
  input  A1, A2, B1, C1;
  output Y;
  assign Y = (~A1&~B1&~C1)|(~A2&~B1&~C1);
endmodule

module sky130_fd_sc_hd__a211oi_4 (A1, A2, B1, C1, Y);
  input  A1, A2, B1, C1;
  output Y;
  assign Y = (~A1&~B1&~C1)|(~A2&~B1&~C1);
endmodule

module sky130_fd_sc_hd__a21bo_1 (A1, A2, B1_N, X);
  input  A1, A2, B1_N;
  output X;
  assign X = (A1&A2)|(~B1_N);
endmodule

module sky130_fd_sc_hd__a21bo_2 (A1, A2, B1_N, X);
  input  A1, A2, B1_N;
  output X;
  assign X = (A1&A2)|(~B1_N);
endmodule

module sky130_fd_sc_hd__a21bo_4 (A1, A2, B1_N, X);
  input  A1, A2, B1_N;
  output X;
  assign X = (A1&A2)|(~B1_N);
endmodule

module sky130_fd_sc_hd__a21boi_0 (A1, A2, B1_N, Y);
  input  A1, A2, B1_N;
  output Y;
  assign Y = (~A1&B1_N)|(~A2&B1_N);
endmodule

module sky130_fd_sc_hd__a21boi_1 (A1, A2, B1_N, Y);
  input  A1, A2, B1_N;
  output Y;
  assign Y = (~A1&B1_N)|(~A2&B1_N);
endmodule

module sky130_fd_sc_hd__a21boi_2 (A1, A2, B1_N, Y);
  input  A1, A2, B1_N;
  output Y;
  assign Y = (~A1&B1_N)|(~A2&B1_N);
endmodule

module sky130_fd_sc_hd__a21boi_4 (A1, A2, B1_N, Y);
  input  A1, A2, B1_N;
  output Y;
  assign Y = (~A1&B1_N)|(~A2&B1_N);
endmodule

module sky130_fd_sc_hd__a21o_1 (A1, A2, B1, X);
  input  A1, A2, B1;
  output X;
  assign X = (A1&A2)|(B1);
endmodule

module sky130_fd_sc_hd__a21o_2 (A1, A2, B1, X);
  input  A1, A2, B1;
  output X;
  assign X = (A1&A2)|(B1);
endmodule

module sky130_fd_sc_hd__a21o_4 (A1, A2, B1, X);
  input  A1, A2, B1;
  output X;
  assign X = (A1&A2)|(B1);
endmodule

module sky130_fd_sc_hd__a21oi_1 (A1, A2, B1, Y);
  input  A1, A2, B1;
  output Y;
  assign Y = (~A1&~B1)|(~A2&~B1);
endmodule

module sky130_fd_sc_hd__a21oi_2 (A1, A2, B1, Y);
  input  A1, A2, B1;
  output Y;
  assign Y = (~A1&~B1)|(~A2&~B1);
endmodule

module sky130_fd_sc_hd__a21oi_4 (A1, A2, B1, Y);
  input  A1, A2, B1;
  output Y;
  assign Y = (~A1&~B1)|(~A2&~B1);
endmodule

module sky130_fd_sc_hd__a221o_1 (A1, A2, B1, B2, C1, X);
  input  A1, A2, B1, B2, C1;
  output X;
  assign X = (B1&B2)|(A1&A2)|(C1);
endmodule

module sky130_fd_sc_hd__a221o_2 (A1, A2, B1, B2, C1, X);
  input  A1, A2, B1, B2, C1;
  output X;
  assign X = (B1&B2)|(A1&A2)|(C1);
endmodule

module sky130_fd_sc_hd__a221o_4 (A1, A2, B1, B2, C1, X);
  input  A1, A2, B1, B2, C1;
  output X;
  assign X = (B1&B2)|(A1&A2)|(C1);
endmodule

module sky130_fd_sc_hd__a221oi_1 (A1, A2, B1, B2, C1, Y);
  input  A1, A2, B1, B2, C1;
  output Y;
  assign Y = (~A1&~B1&~C1)|(~A1&~B2&~C1)|(~A2&~B1&~C1)|(~A2&~B2&~C1);
endmodule

module sky130_fd_sc_hd__a221oi_2 (A1, A2, B1, B2, C1, Y);
  input  A1, A2, B1, B2, C1;
  output Y;
  assign Y = (~A1&~B1&~C1)|(~A1&~B2&~C1)|(~A2&~B1&~C1)|(~A2&~B2&~C1);
endmodule

module sky130_fd_sc_hd__a221oi_4 (A1, A2, B1, B2, C1, Y);
  input  A1, A2, B1, B2, C1;
  output Y;
  assign Y = (~A1&~B1&~C1)|(~A1&~B2&~C1)|(~A2&~B1&~C1)|(~A2&~B2&~C1);
endmodule

module sky130_fd_sc_hd__a222oi_1 (A1, A2, B1, B2, C1, C2, Y);
  input  A1, A2, B1, B2, C1, C2;
  output Y;
  assign Y = (~A1&~B1&~C1)|(~A1&~B1&~C2)|(~A1&~B2&~C1)|(~A2&~B1&~C1)|(~A1&~B2&~C2)|(~A2&~B1&~C2)|(~A2&~B2&~C1)|(~A2&~B2&~C2);
endmodule

module sky130_fd_sc_hd__a22o_1 (A1, A2, B1, B2, X);
  input  A1, A2, B1, B2;
  output X;
  assign X = (B1&B2)|(A1&A2);
endmodule

module sky130_fd_sc_hd__a22o_2 (A1, A2, B1, B2, X);
  input  A1, A2, B1, B2;
  output X;
  assign X = (B1&B2)|(A1&A2);
endmodule

module sky130_fd_sc_hd__a22o_4 (A1, A2, B1, B2, X);
  input  A1, A2, B1, B2;
  output X;
  assign X = (B1&B2)|(A1&A2);
endmodule

module sky130_fd_sc_hd__a22oi_1 (A1, A2, B1, B2, Y);
  input  A1, A2, B1, B2;
  output Y;
  assign Y = (~A1&~B1)|(~A1&~B2)|(~A2&~B1)|(~A2&~B2);
endmodule

module sky130_fd_sc_hd__a22oi_2 (A1, A2, B1, B2, Y);
  input  A1, A2, B1, B2;
  output Y;
  assign Y = (~A1&~B1)|(~A1&~B2)|(~A2&~B1)|(~A2&~B2);
endmodule

module sky130_fd_sc_hd__a22oi_4 (A1, A2, B1, B2, Y);
  input  A1, A2, B1, B2;
  output Y;
  assign Y = (~A1&~B1)|(~A1&~B2)|(~A2&~B1)|(~A2&~B2);
endmodule

module sky130_fd_sc_hd__a2bb2o_1 (A1_N, A2_N, B1, B2, X);
  input  A1_N, A2_N, B1, B2;
  output X;
  assign X = (B1&B2)|(~A1_N&~A2_N);
endmodule

module sky130_fd_sc_hd__a2bb2o_2 (A1_N, A2_N, B1, B2, X);
  input  A1_N, A2_N, B1, B2;
  output X;
  assign X = (B1&B2)|(~A1_N&~A2_N);
endmodule

module sky130_fd_sc_hd__a2bb2o_4 (A1_N, A2_N, B1, B2, X);
  input  A1_N, A2_N, B1, B2;
  output X;
  assign X = (B1&B2)|(~A1_N&~A2_N);
endmodule

module sky130_fd_sc_hd__a2bb2oi_1 (A1_N, A2_N, B1, B2, Y);
  input  A1_N, A2_N, B1, B2;
  output Y;
  assign Y = (A1_N&~B1)|(A1_N&~B2)|(A2_N&~B1)|(A2_N&~B2);
endmodule

module sky130_fd_sc_hd__a2bb2oi_2 (A1_N, A2_N, B1, B2, Y);
  input  A1_N, A2_N, B1, B2;
  output Y;
  assign Y = (A1_N&~B1)|(A1_N&~B2)|(A2_N&~B1)|(A2_N&~B2);
endmodule

module sky130_fd_sc_hd__a2bb2oi_4 (A1_N, A2_N, B1, B2, Y);
  input  A1_N, A2_N, B1, B2;
  output Y;
  assign Y = (A1_N&~B1)|(A1_N&~B2)|(A2_N&~B1)|(A2_N&~B2);
endmodule

module sky130_fd_sc_hd__a311o_1 (A1, A2, A3, B1, C1, X);
  input  A1, A2, A3, B1, C1;
  output X;
  assign X = (A1&A2&A3)|(B1)|(C1);
endmodule

module sky130_fd_sc_hd__a311o_2 (A1, A2, A3, B1, C1, X);
  input  A1, A2, A3, B1, C1;
  output X;
  assign X = (A1&A2&A3)|(B1)|(C1);
endmodule

module sky130_fd_sc_hd__a311o_4 (A1, A2, A3, B1, C1, X);
  input  A1, A2, A3, B1, C1;
  output X;
  assign X = (A1&A2&A3)|(B1)|(C1);
endmodule

module sky130_fd_sc_hd__a311oi_1 (A1, A2, A3, B1, C1, Y);
  input  A1, A2, A3, B1, C1;
  output Y;
  assign Y = (~A1&~B1&~C1)|(~A2&~B1&~C1)|(~A3&~B1&~C1);
endmodule

module sky130_fd_sc_hd__a311oi_2 (A1, A2, A3, B1, C1, Y);
  input  A1, A2, A3, B1, C1;
  output Y;
  assign Y = (~A1&~B1&~C1)|(~A2&~B1&~C1)|(~A3&~B1&~C1);
endmodule

module sky130_fd_sc_hd__a311oi_4 (A1, A2, A3, B1, C1, Y);
  input  A1, A2, A3, B1, C1;
  output Y;
  assign Y = (~A1&~B1&~C1)|(~A2&~B1&~C1)|(~A3&~B1&~C1);
endmodule

module sky130_fd_sc_hd__a31o_1 (A1, A2, A3, B1, X);
  input  A1, A2, A3, B1;
  output X;
  assign X = (A1&A2&A3)|(B1);
endmodule

module sky130_fd_sc_hd__a31o_2 (A1, A2, A3, B1, X);
  input  A1, A2, A3, B1;
  output X;
  assign X = (A1&A2&A3)|(B1);
endmodule

module sky130_fd_sc_hd__a31o_4 (A1, A2, A3, B1, X);
  input  A1, A2, A3, B1;
  output X;
  assign X = (A1&A2&A3)|(B1);
endmodule

module sky130_fd_sc_hd__a31oi_1 (A1, A2, A3, B1, Y);
  input  A1, A2, A3, B1;
  output Y;
  assign Y = (~A1&~B1)|(~A2&~B1)|(~A3&~B1);
endmodule

module sky130_fd_sc_hd__a31oi_2 (A1, A2, A3, B1, Y);
  input  A1, A2, A3, B1;
  output Y;
  assign Y = (~A1&~B1)|(~A2&~B1)|(~A3&~B1);
endmodule

module sky130_fd_sc_hd__a31oi_4 (A1, A2, A3, B1, Y);
  input  A1, A2, A3, B1;
  output Y;
  assign Y = (~A1&~B1)|(~A2&~B1)|(~A3&~B1);
endmodule

module sky130_fd_sc_hd__a32o_1 (A1, A2, A3, B1, B2, X);
  input  A1, A2, A3, B1, B2;
  output X;
  assign X = (A1&A2&A3)|(B1&B2);
endmodule

module sky130_fd_sc_hd__a32o_2 (A1, A2, A3, B1, B2, X);
  input  A1, A2, A3, B1, B2;
  output X;
  assign X = (A1&A2&A3)|(B1&B2);
endmodule

module sky130_fd_sc_hd__a32o_4 (A1, A2, A3, B1, B2, X);
  input  A1, A2, A3, B1, B2;
  output X;
  assign X = (A1&A2&A3)|(B1&B2);
endmodule

module sky130_fd_sc_hd__a32oi_1 (A1, A2, A3, B1, B2, Y);
  input  A1, A2, A3, B1, B2;
  output Y;
  assign Y = (~A1&~B1)|(~A1&~B2)|(~A2&~B1)|(~A3&~B1)|(~A2&~B2)|(~A3&~B2);
endmodule

module sky130_fd_sc_hd__a32oi_2 (A1, A2, A3, B1, B2, Y);
  input  A1, A2, A3, B1, B2;
  output Y;
  assign Y = (~A1&~B1)|(~A1&~B2)|(~A2&~B1)|(~A3&~B1)|(~A2&~B2)|(~A3&~B2);
endmodule

module sky130_fd_sc_hd__a32oi_4 (A1, A2, A3, B1, B2, Y);
  input  A1, A2, A3, B1, B2;
  output Y;
  assign Y = (~A1&~B1)|(~A1&~B2)|(~A2&~B1)|(~A3&~B1)|(~A2&~B2)|(~A3&~B2);
endmodule

module sky130_fd_sc_hd__a41o_1 (A1, A2, A3, A4, B1, X);
  input  A1, A2, A3, A4, B1;
  output X;
  assign X = (A1&A2&A3&A4)|(B1);
endmodule

module sky130_fd_sc_hd__a41o_2 (A1, A2, A3, A4, B1, X);
  input  A1, A2, A3, A4, B1;
  output X;
  assign X = (A1&A2&A3&A4)|(B1);
endmodule

module sky130_fd_sc_hd__a41o_4 (A1, A2, A3, A4, B1, X);
  input  A1, A2, A3, A4, B1;
  output X;
  assign X = (A1&A2&A3&A4)|(B1);
endmodule

module sky130_fd_sc_hd__a41oi_1 (A1, A2, A3, A4, B1, Y);
  input  A1, A2, A3, A4, B1;
  output Y;
  assign Y = (~A1&~B1)|(~A2&~B1)|(~A3&~B1)|(~A4&~B1);
endmodule

module sky130_fd_sc_hd__a41oi_2 (A1, A2, A3, A4, B1, Y);
  input  A1, A2, A3, A4, B1;
  output Y;
  assign Y = (~A1&~B1)|(~A2&~B1)|(~A3&~B1)|(~A4&~B1);
endmodule

module sky130_fd_sc_hd__a41oi_4 (A1, A2, A3, A4, B1, Y);
  input  A1, A2, A3, A4, B1;
  output Y;
  assign Y = (~A1&~B1)|(~A2&~B1)|(~A3&~B1)|(~A4&~B1);
endmodule

module sky130_fd_sc_hd__and2_0 (A, B, X);
  input  A, B;
  output X;
  assign X = (A&B);
endmodule

module sky130_fd_sc_hd__and2_1 (A, B, X);
  input  A, B;
  output X;
  assign X = (A&B);
endmodule

module sky130_fd_sc_hd__and2_2 (A, B, X);
  input  A, B;
  output X;
  assign X = (A&B);
endmodule

module sky130_fd_sc_hd__and2_4 (A, B, X);
  input  A, B;
  output X;
  assign X = (A&B);
endmodule

module sky130_fd_sc_hd__and2b_1 (A_N, B, X);
  input  A_N, B;
  output X;
  assign X = (~A_N&B);
endmodule

module sky130_fd_sc_hd__and2b_2 (A_N, B, X);
  input  A_N, B;
  output X;
  assign X = (~A_N&B);
endmodule

module sky130_fd_sc_hd__and2b_4 (A_N, B, X);
  input  A_N, B;
  output X;
  assign X = (~A_N&B);
endmodule

module sky130_fd_sc_hd__and3_1 (A, B, C, X);
  input  A, B, C;
  output X;
  assign X = (A&B&C);
endmodule

module sky130_fd_sc_hd__and3_2 (A, B, C, X);
  input  A, B, C;
  output X;
  assign X = (A&B&C);
endmodule

module sky130_fd_sc_hd__and3_4 (A, B, C, X);
  input  A, B, C;
  output X;
  assign X = (A&B&C);
endmodule

module sky130_fd_sc_hd__and3b_1 (A_N, B, C, X);
  input  A_N, B, C;
  output X;
  assign X = (~A_N&B&C);
endmodule

module sky130_fd_sc_hd__and3b_2 (A_N, B, C, X);
  input  A_N, B, C;
  output X;
  assign X = (~A_N&B&C);
endmodule

module sky130_fd_sc_hd__and3b_4 (A_N, B, C, X);
  input  A_N, B, C;
  output X;
  assign X = (~A_N&B&C);
endmodule

module sky130_fd_sc_hd__and4_1 (A, B, C, D, X);
  input  A, B, C, D;
  output X;
  assign X = (A&B&C&D);
endmodule

module sky130_fd_sc_hd__and4_2 (A, B, C, D, X);
  input  A, B, C, D;
  output X;
  assign X = (A&B&C&D);
endmodule

module sky130_fd_sc_hd__and4_4 (A, B, C, D, X);
  input  A, B, C, D;
  output X;
  assign X = (A&B&C&D);
endmodule

module sky130_fd_sc_hd__and4b_1 (A_N, B, C, D, X);
  input  A_N, B, C, D;
  output X;
  assign X = (~A_N&B&C&D);
endmodule

module sky130_fd_sc_hd__and4b_2 (A_N, B, C, D, X);
  input  A_N, B, C, D;
  output X;
  assign X = (~A_N&B&C&D);
endmodule

module sky130_fd_sc_hd__and4b_4 (A_N, B, C, D, X);
  input  A_N, B, C, D;
  output X;
  assign X = (~A_N&B&C&D);
endmodule

module sky130_fd_sc_hd__and4bb_1 (A_N, B_N, C, D, X);
  input  A_N, B_N, C, D;
  output X;
  assign X = (~A_N&~B_N&C&D);
endmodule

module sky130_fd_sc_hd__and4bb_2 (A_N, B_N, C, D, X);
  input  A_N, B_N, C, D;
  output X;
  assign X = (~A_N&~B_N&C&D);
endmodule

module sky130_fd_sc_hd__and4bb_4 (A_N, B_N, C, D, X);
  input  A_N, B_N, C, D;
  output X;
  assign X = (~A_N&~B_N&C&D);
endmodule

module sky130_fd_sc_hd__buf_1 (A, X);
  input  A;
  output X;
  assign X = (A);
endmodule

module sky130_fd_sc_hd__buf_12 (A, X);
  input  A;
  output X;
  assign X = (A);
endmodule

module sky130_fd_sc_hd__buf_16 (A, X);
  input  A;
  output X;
  assign X = (A);
endmodule

module sky130_fd_sc_hd__buf_2 (A, X);
  input  A;
  output X;
  assign X = (A);
endmodule

module sky130_fd_sc_hd__buf_4 (A, X);
  input  A;
  output X;
  assign X = (A);
endmodule

module sky130_fd_sc_hd__buf_6 (A, X);
  input  A;
  output X;
  assign X = (A);
endmodule

module sky130_fd_sc_hd__buf_8 (A, X);
  input  A;
  output X;
  assign X = (A);
endmodule

module sky130_fd_sc_hd__bufbuf_16 (A, X);
  input  A;
  output X;
  assign X = (A);
endmodule

module sky130_fd_sc_hd__bufbuf_8 (A, X);
  input  A;
  output X;
  assign X = (A);
endmodule

module sky130_fd_sc_hd__bufinv_16 (A, Y);
  input  A;
  output Y;
  assign Y = (~A);
endmodule

module sky130_fd_sc_hd__bufinv_8 (A, Y);
  input  A;
  output Y;
  assign Y = (~A);
endmodule

module sky130_fd_sc_hd__clkbuf_1 (A, X);
  input  A;
  output X;
  assign X = (A);
endmodule

module sky130_fd_sc_hd__clkbuf_16 (A, X);
  input  A;
  output X;
  assign X = (A);
endmodule

module sky130_fd_sc_hd__clkbuf_2 (A, X);
  input  A;
  output X;
  assign X = (A);
endmodule

module sky130_fd_sc_hd__clkbuf_4 (A, X);
  input  A;
  output X;
  assign X = (A);
endmodule

module sky130_fd_sc_hd__clkbuf_8 (A, X);
  input  A;
  output X;
  assign X = (A);
endmodule

module sky130_fd_sc_hd__clkdlybuf4s15_1 (A, X);
  input  A;
  output X;
  assign X = (A);
endmodule

module sky130_fd_sc_hd__clkdlybuf4s15_2 (A, X);
  input  A;
  output X;
  assign X = (A);
endmodule

module sky130_fd_sc_hd__clkdlybuf4s18_1 (A, X);
  input  A;
  output X;
  assign X = (A);
endmodule

module sky130_fd_sc_hd__clkdlybuf4s18_2 (A, X);
  input  A;
  output X;
  assign X = (A);
endmodule

module sky130_fd_sc_hd__clkdlybuf4s25_1 (A, X);
  input  A;
  output X;
  assign X = (A);
endmodule

module sky130_fd_sc_hd__clkdlybuf4s25_2 (A, X);
  input  A;
  output X;
  assign X = (A);
endmodule

module sky130_fd_sc_hd__clkdlybuf4s50_1 (A, X);
  input  A;
  output X;
  assign X = (A);
endmodule

module sky130_fd_sc_hd__clkdlybuf4s50_2 (A, X);
  input  A;
  output X;
  assign X = (A);
endmodule

module sky130_fd_sc_hd__clkinv_1 (A, Y);
  input  A;
  output Y;
  assign Y = (~A);
endmodule

module sky130_fd_sc_hd__clkinv_16 (A, Y);
  input  A;
  output Y;
  assign Y = (~A);
endmodule

module sky130_fd_sc_hd__clkinv_2 (A, Y);
  input  A;
  output Y;
  assign Y = (~A);
endmodule

module sky130_fd_sc_hd__clkinv_4 (A, Y);
  input  A;
  output Y;
  assign Y = (~A);
endmodule

module sky130_fd_sc_hd__clkinv_8 (A, Y);
  input  A;
  output Y;
  assign Y = (~A);
endmodule

module sky130_fd_sc_hd__clkinvlp_2 (A, Y);
  input  A;
  output Y;
  assign Y = (~A);
endmodule

module sky130_fd_sc_hd__clkinvlp_4 (A, Y);
  input  A;
  output Y;
  assign Y = (~A);
endmodule

module sky130_fd_sc_hd__conb_1 (HI, LO);
  output HI, LO;
  assign HI = 1'b1;
  assign LO = 1'b0;
endmodule

module sky130_fd_sc_hd__dfbbn_1 (CLK_N, D, RESET_B, SET_B, Q, Q_N);
  input  CLK_N, D, RESET_B, SET_B;
  output reg  Q;
  output wire Q_N;
  assign Q_N = ~Q;
  always @(negedge CLK_N) begin
    if (RESET_B == 1'b0) begin
      Q <= 1'b0;
    end else if (SET_B == 1'b0) begin
      Q <= 1'b1;
    end else begin
      Q <= D;
    end
  end
endmodule

module sky130_fd_sc_hd__dfbbn_2 (CLK_N, D, RESET_B, SET_B, Q, Q_N);
  input  CLK_N, D, RESET_B, SET_B;
  output reg  Q;
  output wire Q_N;
  assign Q_N = ~Q;
  always @(negedge CLK_N) begin
    if (RESET_B == 1'b0) begin
      Q <= 1'b0;
    end else if (SET_B == 1'b0) begin
      Q <= 1'b1;
    end else begin
      Q <= D;
    end
  end
endmodule

module sky130_fd_sc_hd__dfbbp_1 (CLK, D, RESET_B, SET_B, Q, Q_N);
  input  CLK, D, RESET_B, SET_B;
  output reg  Q;
  output wire Q_N;
  assign Q_N = ~Q;
  always @(posedge CLK) begin
    if (RESET_B == 1'b0) begin
      Q <= 1'b0;
    end else if (SET_B == 1'b0) begin
      Q <= 1'b1;
    end else begin
      Q <= D;
    end
  end
endmodule

module sky130_fd_sc_hd__dfrbp_1 (CLK, D, RESET_B, Q, Q_N);
  input  CLK, D, RESET_B;
  output reg  Q;
  output wire Q_N;
  assign Q_N = ~Q;
  always @(posedge CLK) begin
    if (RESET_B == 1'b0) Q <= 1'b0;
    else Q <= D;
  end
endmodule

module sky130_fd_sc_hd__dfrbp_2 (CLK, D, RESET_B, Q, Q_N);
  input  CLK, D, RESET_B;
  output reg  Q;
  output wire Q_N;
  assign Q_N = ~Q;
  always @(posedge CLK) begin
    if (RESET_B == 1'b0) Q <= 1'b0;
    else Q <= D;
  end
endmodule

module sky130_fd_sc_hd__dfrtn_1 (CLK_N, D, RESET_B, Q);
  input  CLK_N, D, RESET_B;
  output reg  Q;
  always @(negedge CLK_N) begin
    if (RESET_B == 1'b0) Q <= 1'b0;
    else Q <= D;
  end
endmodule

module sky130_fd_sc_hd__dfrtp_1 (CLK, D, RESET_B, Q);
  input  CLK, D, RESET_B;
  output reg  Q;
  always @(posedge CLK) begin
    if (RESET_B == 1'b0) Q <= 1'b0;
    else Q <= D;
  end
endmodule

module sky130_fd_sc_hd__dfrtp_2 (CLK, D, RESET_B, Q);
  input  CLK, D, RESET_B;
  output reg  Q;
  always @(posedge CLK) begin
    if (RESET_B == 1'b0) Q <= 1'b0;
    else Q <= D;
  end
endmodule

module sky130_fd_sc_hd__dfrtp_4 (CLK, D, RESET_B, Q);
  input  CLK, D, RESET_B;
  output reg  Q;
  always @(posedge CLK) begin
    if (RESET_B == 1'b0) Q <= 1'b0;
    else Q <= D;
  end
endmodule

module sky130_fd_sc_hd__dfsbp_1 (CLK, D, SET_B, Q, Q_N);
  input  CLK, D, SET_B;
  output reg  Q;
  output wire Q_N;
  assign Q_N = ~Q;
  always @(posedge CLK) begin
    Q <= D;
  end
endmodule

module sky130_fd_sc_hd__dfsbp_2 (CLK, D, SET_B, Q, Q_N);
  input  CLK, D, SET_B;
  output reg  Q;
  output wire Q_N;
  assign Q_N = ~Q;
  always @(posedge CLK) begin
    Q <= D;
  end
endmodule

module sky130_fd_sc_hd__dfstp_1 (CLK, D, SET_B, Q);
  input  CLK, D, SET_B;
  output reg  Q;
  always @(posedge CLK) begin
    Q <= D;
  end
endmodule

module sky130_fd_sc_hd__dfstp_2 (CLK, D, SET_B, Q);
  input  CLK, D, SET_B;
  output reg  Q;
  always @(posedge CLK) begin
    Q <= D;
  end
endmodule

module sky130_fd_sc_hd__dfstp_4 (CLK, D, SET_B, Q);
  input  CLK, D, SET_B;
  output reg  Q;
  always @(posedge CLK) begin
    Q <= D;
  end
endmodule

module sky130_fd_sc_hd__dfxbp_1 (CLK, D, Q, Q_N);
  input  CLK, D;
  output reg  Q;
  output wire Q_N;
  assign Q_N = ~Q;
  always @(posedge CLK) begin
    Q <= D;
  end
endmodule

module sky130_fd_sc_hd__dfxbp_2 (CLK, D, Q, Q_N);
  input  CLK, D;
  output reg  Q;
  output wire Q_N;
  assign Q_N = ~Q;
  always @(posedge CLK) begin
    Q <= D;
  end
endmodule

module sky130_fd_sc_hd__dfxtp_1 (CLK, D, Q);
  input  CLK, D;
  output reg  Q;
  always @(posedge CLK) begin
    Q <= D;
  end
endmodule

module sky130_fd_sc_hd__dfxtp_2 (CLK, D, Q);
  input  CLK, D;
  output reg  Q;
  always @(posedge CLK) begin
    Q <= D;
  end
endmodule

module sky130_fd_sc_hd__dfxtp_4 (CLK, D, Q);
  input  CLK, D;
  output reg  Q;
  always @(posedge CLK) begin
    Q <= D;
  end
endmodule

module sky130_fd_sc_hd__dlrbn_1 (D, GATE_N, RESET_B, Q, Q_N);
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

module sky130_fd_sc_hd__dlrbn_2 (D, GATE_N, RESET_B, Q, Q_N);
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

module sky130_fd_sc_hd__dlrbp_1 (D, GATE, RESET_B, Q, Q_N);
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

module sky130_fd_sc_hd__dlrbp_2 (D, GATE, RESET_B, Q, Q_N);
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

module sky130_fd_sc_hd__dlrtn_1 (D, GATE_N, RESET_B, Q);
  input  D, GATE_N, RESET_B;
  output reg  Q;
  always @* begin
    if (RESET_B == 1'b1) Q <= 1'b0;
    else
    if (GATE_N) Q <= D;
  end
endmodule

module sky130_fd_sc_hd__dlrtn_2 (D, GATE_N, RESET_B, Q);
  input  D, GATE_N, RESET_B;
  output reg  Q;
  always @* begin
    if (RESET_B == 1'b1) Q <= 1'b0;
    else
    if (GATE_N) Q <= D;
  end
endmodule

module sky130_fd_sc_hd__dlrtn_4 (D, GATE_N, RESET_B, Q);
  input  D, GATE_N, RESET_B;
  output reg  Q;
  always @* begin
    if (RESET_B == 1'b1) Q <= 1'b0;
    else
    if (GATE_N) Q <= D;
  end
endmodule

module sky130_fd_sc_hd__dlrtp_1 (D, GATE, RESET_B, Q);
  input  D, GATE, RESET_B;
  output reg  Q;
  always @* begin
    if (RESET_B == 1'b1) Q <= 1'b0;
    else
    if (GATE) Q <= D;
  end
endmodule

module sky130_fd_sc_hd__dlrtp_2 (D, GATE, RESET_B, Q);
  input  D, GATE, RESET_B;
  output reg  Q;
  always @* begin
    if (RESET_B == 1'b1) Q <= 1'b0;
    else
    if (GATE) Q <= D;
  end
endmodule

module sky130_fd_sc_hd__dlrtp_4 (D, GATE, RESET_B, Q);
  input  D, GATE, RESET_B;
  output reg  Q;
  always @* begin
    if (RESET_B == 1'b1) Q <= 1'b0;
    else
    if (GATE) Q <= D;
  end
endmodule

module sky130_fd_sc_hd__dlxbn_1 (D, GATE_N, Q, Q_N);
  input  D, GATE_N;
  output reg  Q;
  output wire Q_N;
  assign Q_N = ~Q;
  always @* begin
    if (GATE_N) Q <= D;
  end
endmodule

module sky130_fd_sc_hd__dlxbn_2 (D, GATE_N, Q, Q_N);
  input  D, GATE_N;
  output reg  Q;
  output wire Q_N;
  assign Q_N = ~Q;
  always @* begin
    if (GATE_N) Q <= D;
  end
endmodule

module sky130_fd_sc_hd__dlxbp_1 (D, GATE, Q, Q_N);
  input  D, GATE;
  output reg  Q;
  output wire Q_N;
  assign Q_N = ~Q;
  always @* begin
    if (GATE) Q <= D;
  end
endmodule

module sky130_fd_sc_hd__dlxtn_1 (D, GATE_N, Q);
  input  D, GATE_N;
  output reg  Q;
  always @* begin
    if (GATE_N) Q <= D;
  end
endmodule

module sky130_fd_sc_hd__dlxtn_2 (D, GATE_N, Q);
  input  D, GATE_N;
  output reg  Q;
  always @* begin
    if (GATE_N) Q <= D;
  end
endmodule

module sky130_fd_sc_hd__dlxtn_4 (D, GATE_N, Q);
  input  D, GATE_N;
  output reg  Q;
  always @* begin
    if (GATE_N) Q <= D;
  end
endmodule

module sky130_fd_sc_hd__dlxtp_1 (D, GATE, Q);
  input  D, GATE;
  output reg  Q;
  always @* begin
    if (GATE) Q <= D;
  end
endmodule

module sky130_fd_sc_hd__dlygate4sd1_1 (A, X);
  input  A;
  output X;
  assign X = (A);
endmodule

module sky130_fd_sc_hd__dlygate4sd2_1 (A, X);
  input  A;
  output X;
  assign X = (A);
endmodule

module sky130_fd_sc_hd__dlygate4sd3_1 (A, X);
  input  A;
  output X;
  assign X = (A);
endmodule

module sky130_fd_sc_hd__dlymetal6s2s_1 (A, X);
  input  A;
  output X;
  assign X = (A);
endmodule

module sky130_fd_sc_hd__dlymetal6s4s_1 (A, X);
  input  A;
  output X;
  assign X = (A);
endmodule

module sky130_fd_sc_hd__dlymetal6s6s_1 (A, X);
  input  A;
  output X;
  assign X = (A);
endmodule

module sky130_fd_sc_hd__ebufn_1 (A, TE_B, Z);
  input  A, TE_B;
  output Z;
  assign Z = (A);
endmodule

module sky130_fd_sc_hd__ebufn_2 (A, TE_B, Z);
  input  A, TE_B;
  output Z;
  assign Z = (A);
endmodule

module sky130_fd_sc_hd__ebufn_4 (A, TE_B, Z);
  input  A, TE_B;
  output Z;
  assign Z = (A);
endmodule

module sky130_fd_sc_hd__ebufn_8 (A, TE_B, Z);
  input  A, TE_B;
  output Z;
  assign Z = (A);
endmodule

module sky130_fd_sc_hd__edfxbp_1 (CLK, D, DE, Q, Q_N);
  input  CLK, D, DE;
  output reg  Q;
  output wire Q_N;
  assign Q_N = ~Q;
  always @(posedge CLK) begin
    Q <= (D&DE)|(Q&~DE);
  end
endmodule

module sky130_fd_sc_hd__edfxtp_1 (CLK, D, DE, Q);
  input  CLK, D, DE;
  output reg  Q;
  always @(posedge CLK) begin
    Q <= (D&DE)|(Q&~DE);
  end
endmodule

module sky130_fd_sc_hd__einvn_0 (A, TE_B, Z);
  input  A, TE_B;
  output Z;
  assign Z = (~A);
endmodule

module sky130_fd_sc_hd__einvn_1 (A, TE_B, Z);
  input  A, TE_B;
  output Z;
  assign Z = (~A);
endmodule

module sky130_fd_sc_hd__einvn_2 (A, TE_B, Z);
  input  A, TE_B;
  output Z;
  assign Z = (~A);
endmodule

module sky130_fd_sc_hd__einvn_4 (A, TE_B, Z);
  input  A, TE_B;
  output Z;
  assign Z = (~A);
endmodule

module sky130_fd_sc_hd__einvn_8 (A, TE_B, Z);
  input  A, TE_B;
  output Z;
  assign Z = (~A);
endmodule

module sky130_fd_sc_hd__einvp_1 (A, TE, Z);
  input  A, TE;
  output Z;
  assign Z = (~A);
endmodule

module sky130_fd_sc_hd__einvp_2 (A, TE, Z);
  input  A, TE;
  output Z;
  assign Z = (~A);
endmodule

module sky130_fd_sc_hd__einvp_4 (A, TE, Z);
  input  A, TE;
  output Z;
  assign Z = (~A);
endmodule

module sky130_fd_sc_hd__einvp_8 (A, TE, Z);
  input  A, TE;
  output Z;
  assign Z = (~A);
endmodule

module sky130_fd_sc_hd__fa_1 (A, B, CIN, COUT, SUM);
  input  A, B, CIN;
  output COUT, SUM;
  assign COUT = (A&B)|(A&CIN)|(B&CIN);
  assign SUM = (A&~B&~CIN)|(~A&B&~CIN)|(~A&~B&CIN)|(A&B&CIN);
endmodule

module sky130_fd_sc_hd__fa_2 (A, B, CIN, COUT, SUM);
  input  A, B, CIN;
  output COUT, SUM;
  assign COUT = (A&B)|(A&CIN)|(B&CIN);
  assign SUM = (A&~B&~CIN)|(~A&B&~CIN)|(~A&~B&CIN)|(A&B&CIN);
endmodule

module sky130_fd_sc_hd__fa_4 (A, B, CIN, COUT, SUM);
  input  A, B, CIN;
  output COUT, SUM;
  assign COUT = (A&B)|(A&CIN)|(B&CIN);
  assign SUM = (A&~B&~CIN)|(~A&B&~CIN)|(~A&~B&CIN)|(A&B&CIN);
endmodule

module sky130_fd_sc_hd__fah_1 (A, B, CI, COUT, SUM);
  input  A, B, CI;
  output COUT, SUM;
  assign COUT = (A&B)|(A&CI)|(B&CI);
  assign SUM = (A&~B&~CI)|(~A&B&~CI)|(~A&~B&CI)|(A&B&CI);
endmodule

module sky130_fd_sc_hd__fahcin_1 (A, B, CIN, COUT, SUM);
  input  A, B, CIN;
  output COUT, SUM;
  assign COUT = (A&~CIN)|(A&B)|(B&~CIN);
  assign SUM = (~A&~B&~CIN)|(A&B&~CIN)|(A&~B&CIN)|(~A&B&CIN);
endmodule

module sky130_fd_sc_hd__fahcon_1 (A, B, CI, COUT_N, SUM);
  input  A, B, CI;
  output COUT_N, SUM;
  assign COUT_N = (~A&~CI)|(~A&~B)|(~B&~CI);
  assign SUM = (A&~B&~CI)|(~A&B&~CI)|(~A&~B&CI)|(A&B&CI);
endmodule

module sky130_fd_sc_hd__ha_1 (A, B, COUT, SUM);
  input  A, B;
  output COUT, SUM;
  assign COUT = (A&B);
  assign SUM = (A&~B)|(~A&B);
endmodule

module sky130_fd_sc_hd__ha_2 (A, B, COUT, SUM);
  input  A, B;
  output COUT, SUM;
  assign COUT = (A&B);
  assign SUM = (A&~B)|(~A&B);
endmodule

module sky130_fd_sc_hd__ha_4 (A, B, COUT, SUM);
  input  A, B;
  output COUT, SUM;
  assign COUT = (A&B);
  assign SUM = (A&~B)|(~A&B);
endmodule

module sky130_fd_sc_hd__inv_1 (A, Y);
  input  A;
  output Y;
  assign Y = (~A);
endmodule

module sky130_fd_sc_hd__inv_12 (A, Y);
  input  A;
  output Y;
  assign Y = (~A);
endmodule

module sky130_fd_sc_hd__inv_16 (A, Y);
  input  A;
  output Y;
  assign Y = (~A);
endmodule

module sky130_fd_sc_hd__inv_2 (A, Y);
  input  A;
  output Y;
  assign Y = (~A);
endmodule

module sky130_fd_sc_hd__inv_4 (A, Y);
  input  A;
  output Y;
  assign Y = (~A);
endmodule

module sky130_fd_sc_hd__inv_6 (A, Y);
  input  A;
  output Y;
  assign Y = (~A);
endmodule

module sky130_fd_sc_hd__inv_8 (A, Y);
  input  A;
  output Y;
  assign Y = (~A);
endmodule

module sky130_fd_sc_hd__lpflow_clkbufkapwr_1 (A, X);
  input  A;
  output X;
  assign X = (A);
endmodule

module sky130_fd_sc_hd__lpflow_clkbufkapwr_16 (A, X);
  input  A;
  output X;
  assign X = (A);
endmodule

module sky130_fd_sc_hd__lpflow_clkbufkapwr_2 (A, X);
  input  A;
  output X;
  assign X = (A);
endmodule

module sky130_fd_sc_hd__lpflow_clkbufkapwr_4 (A, X);
  input  A;
  output X;
  assign X = (A);
endmodule

module sky130_fd_sc_hd__lpflow_clkbufkapwr_8 (A, X);
  input  A;
  output X;
  assign X = (A);
endmodule

module sky130_fd_sc_hd__lpflow_clkinvkapwr_1 (A, Y);
  input  A;
  output Y;
  assign Y = (~A);
endmodule

module sky130_fd_sc_hd__lpflow_clkinvkapwr_16 (A, Y);
  input  A;
  output Y;
  assign Y = (~A);
endmodule

module sky130_fd_sc_hd__lpflow_clkinvkapwr_2 (A, Y);
  input  A;
  output Y;
  assign Y = (~A);
endmodule

module sky130_fd_sc_hd__lpflow_clkinvkapwr_4 (A, Y);
  input  A;
  output Y;
  assign Y = (~A);
endmodule

module sky130_fd_sc_hd__lpflow_clkinvkapwr_8 (A, Y);
  input  A;
  output Y;
  assign Y = (~A);
endmodule

module sky130_fd_sc_hd__lpflow_inputiso0n_1 (A, SLEEP_B, X);
  input  A, SLEEP_B;
  output X;
  assign X = (SLEEP_B&A);
endmodule

module sky130_fd_sc_hd__lpflow_inputiso0p_1 (A, SLEEP, X);
  input  A, SLEEP;
  output X;
  assign X = (~SLEEP&A);
endmodule

module sky130_fd_sc_hd__lpflow_inputiso1n_1 (A, SLEEP_B, X);
  input  A, SLEEP_B;
  output X;
  assign X = (A)|(~SLEEP_B);
endmodule

module sky130_fd_sc_hd__lpflow_inputiso1p_1 (A, SLEEP, X);
  input  A, SLEEP;
  output X;
  assign X = (A)|(SLEEP);
endmodule

module sky130_fd_sc_hd__lpflow_inputisolatch_1 (D, SLEEP_B, Q);
  input  D, SLEEP_B;
  output reg  Q;
  always @* begin
    if (SLEEP_B) Q <= D;
  end
endmodule

module sky130_fd_sc_hd__lpflow_isobufsrc_1 (A, SLEEP, X);
  input  A, SLEEP;
  output X;
  assign X = (A&~SLEEP);
endmodule

module sky130_fd_sc_hd__lpflow_isobufsrc_16 (A, SLEEP, X);
  input  A, SLEEP;
  output X;
  assign X = (A&~SLEEP);
endmodule

module sky130_fd_sc_hd__lpflow_isobufsrc_2 (A, SLEEP, X);
  input  A, SLEEP;
  output X;
  assign X = (A&~SLEEP);
endmodule

module sky130_fd_sc_hd__lpflow_isobufsrc_4 (A, SLEEP, X);
  input  A, SLEEP;
  output X;
  assign X = (A&~SLEEP);
endmodule

module sky130_fd_sc_hd__lpflow_isobufsrc_8 (A, SLEEP, X);
  input  A, SLEEP;
  output X;
  assign X = (A&~SLEEP);
endmodule

module sky130_fd_sc_hd__lpflow_isobufsrckapwr_16 (A, SLEEP, X);
  input  A, SLEEP;
  output X;
  assign X = (A&~SLEEP);
endmodule

module sky130_fd_sc_hd__lpflow_lsbuf_lh_hl_isowell_tap_1 (A, X);
  input  A;
  output X;
  assign X = (A);
endmodule

module sky130_fd_sc_hd__lpflow_lsbuf_lh_hl_isowell_tap_2 (A, X);
  input  A;
  output X;
  assign X = (A);
endmodule

module sky130_fd_sc_hd__lpflow_lsbuf_lh_hl_isowell_tap_4 (A, X);
  input  A;
  output X;
  assign X = (A);
endmodule

module sky130_fd_sc_hd__lpflow_lsbuf_lh_isowell_4 (A, X);
  input  A;
  output X;
  assign X = (A);
endmodule

module sky130_fd_sc_hd__lpflow_lsbuf_lh_isowell_tap_1 (A, X);
  input  A;
  output X;
  assign X = (A);
endmodule

module sky130_fd_sc_hd__lpflow_lsbuf_lh_isowell_tap_2 (A, X);
  input  A;
  output X;
  assign X = (A);
endmodule

module sky130_fd_sc_hd__lpflow_lsbuf_lh_isowell_tap_4 (A, X);
  input  A;
  output X;
  assign X = (A);
endmodule

module sky130_fd_sc_hd__macro_sparecell (LO);
  output LO;
  assign LO = 1'b0;
endmodule

module sky130_fd_sc_hd__maj3_1 (A, B, C, X);
  input  A, B, C;
  output X;
  assign X = (A&B)|(A&C)|(B&C);
endmodule

module sky130_fd_sc_hd__maj3_2 (A, B, C, X);
  input  A, B, C;
  output X;
  assign X = (A&B)|(A&C)|(B&C);
endmodule

module sky130_fd_sc_hd__maj3_4 (A, B, C, X);
  input  A, B, C;
  output X;
  assign X = (A&B)|(A&C)|(B&C);
endmodule

module sky130_fd_sc_hd__mux2_1 (A0, A1, S, X);
  input  A0, A1, S;
  output X;
  assign X = (A0&~S)|(A1&S);
endmodule

module sky130_fd_sc_hd__mux2_2 (A0, A1, S, X);
  input  A0, A1, S;
  output X;
  assign X = (A0&~S)|(A1&S);
endmodule

module sky130_fd_sc_hd__mux2_4 (A0, A1, S, X);
  input  A0, A1, S;
  output X;
  assign X = (A0&~S)|(A1&S);
endmodule

module sky130_fd_sc_hd__mux2_8 (A0, A1, S, X);
  input  A0, A1, S;
  output X;
  assign X = (A0&~S)|(A1&S);
endmodule

module sky130_fd_sc_hd__mux2i_1 (A0, A1, S, Y);
  input  A0, A1, S;
  output Y;
  assign Y = (~A0&~S)|(~A1&S);
endmodule

module sky130_fd_sc_hd__mux2i_2 (A0, A1, S, Y);
  input  A0, A1, S;
  output Y;
  assign Y = (~A0&~S)|(~A1&S);
endmodule

module sky130_fd_sc_hd__mux2i_4 (A0, A1, S, Y);
  input  A0, A1, S;
  output Y;
  assign Y = (~A0&~S)|(~A1&S);
endmodule

module sky130_fd_sc_hd__mux4_1 (A0, A1, A2, A3, S0, S1, X);
  input  A0, A1, A2, A3, S0, S1;
  output X;
  assign X = (A0&~S0&~S1)|(A1&S0&~S1)|(A2&~S0&S1)|(A3&S0&S1);
endmodule

module sky130_fd_sc_hd__mux4_2 (A0, A1, A2, A3, S0, S1, X);
  input  A0, A1, A2, A3, S0, S1;
  output X;
  assign X = (A0&~S0&~S1)|(A1&S0&~S1)|(A2&~S0&S1)|(A3&S0&S1);
endmodule

module sky130_fd_sc_hd__mux4_4 (A0, A1, A2, A3, S0, S1, X);
  input  A0, A1, A2, A3, S0, S1;
  output X;
  assign X = (A0&~S0&~S1)|(A1&S0&~S1)|(A2&~S0&S1)|(A3&S0&S1);
endmodule

module sky130_fd_sc_hd__nand2_1 (A, B, Y);
  input  A, B;
  output Y;
  assign Y = (~A)|(~B);
endmodule

module sky130_fd_sc_hd__nand2_2 (A, B, Y);
  input  A, B;
  output Y;
  assign Y = (~A)|(~B);
endmodule

module sky130_fd_sc_hd__nand2_4 (A, B, Y);
  input  A, B;
  output Y;
  assign Y = (~A)|(~B);
endmodule

module sky130_fd_sc_hd__nand2_8 (A, B, Y);
  input  A, B;
  output Y;
  assign Y = (~A)|(~B);
endmodule

module sky130_fd_sc_hd__nand2b_1 (A_N, B, Y);
  input  A_N, B;
  output Y;
  assign Y = (A_N)|(~B);
endmodule

module sky130_fd_sc_hd__nand2b_2 (A_N, B, Y);
  input  A_N, B;
  output Y;
  assign Y = (A_N)|(~B);
endmodule

module sky130_fd_sc_hd__nand2b_4 (A_N, B, Y);
  input  A_N, B;
  output Y;
  assign Y = (A_N)|(~B);
endmodule

module sky130_fd_sc_hd__nand3_1 (A, B, C, Y);
  input  A, B, C;
  output Y;
  assign Y = (~A)|(~B)|(~C);
endmodule

module sky130_fd_sc_hd__nand3_2 (A, B, C, Y);
  input  A, B, C;
  output Y;
  assign Y = (~A)|(~B)|(~C);
endmodule

module sky130_fd_sc_hd__nand3_4 (A, B, C, Y);
  input  A, B, C;
  output Y;
  assign Y = (~A)|(~B)|(~C);
endmodule

module sky130_fd_sc_hd__nand3b_1 (A_N, B, C, Y);
  input  A_N, B, C;
  output Y;
  assign Y = (A_N)|(~B)|(~C);
endmodule

module sky130_fd_sc_hd__nand3b_2 (A_N, B, C, Y);
  input  A_N, B, C;
  output Y;
  assign Y = (A_N)|(~B)|(~C);
endmodule

module sky130_fd_sc_hd__nand3b_4 (A_N, B, C, Y);
  input  A_N, B, C;
  output Y;
  assign Y = (A_N)|(~B)|(~C);
endmodule

module sky130_fd_sc_hd__nand4_1 (A, B, C, D, Y);
  input  A, B, C, D;
  output Y;
  assign Y = (~A)|(~B)|(~C)|(~D);
endmodule

module sky130_fd_sc_hd__nand4_2 (A, B, C, D, Y);
  input  A, B, C, D;
  output Y;
  assign Y = (~A)|(~B)|(~C)|(~D);
endmodule

module sky130_fd_sc_hd__nand4_4 (A, B, C, D, Y);
  input  A, B, C, D;
  output Y;
  assign Y = (~A)|(~B)|(~C)|(~D);
endmodule

module sky130_fd_sc_hd__nand4b_1 (A_N, B, C, D, Y);
  input  A_N, B, C, D;
  output Y;
  assign Y = (A_N)|(~B)|(~C)|(~D);
endmodule

module sky130_fd_sc_hd__nand4b_2 (A_N, B, C, D, Y);
  input  A_N, B, C, D;
  output Y;
  assign Y = (A_N)|(~B)|(~C)|(~D);
endmodule

module sky130_fd_sc_hd__nand4b_4 (A_N, B, C, D, Y);
  input  A_N, B, C, D;
  output Y;
  assign Y = (A_N)|(~B)|(~C)|(~D);
endmodule

module sky130_fd_sc_hd__nand4bb_1 (A_N, B_N, C, D, Y);
  input  A_N, B_N, C, D;
  output Y;
  assign Y = (A_N)|(B_N)|(~C)|(~D);
endmodule

module sky130_fd_sc_hd__nand4bb_2 (A_N, B_N, C, D, Y);
  input  A_N, B_N, C, D;
  output Y;
  assign Y = (A_N)|(B_N)|(~C)|(~D);
endmodule

module sky130_fd_sc_hd__nand4bb_4 (A_N, B_N, C, D, Y);
  input  A_N, B_N, C, D;
  output Y;
  assign Y = (A_N)|(B_N)|(~C)|(~D);
endmodule

module sky130_fd_sc_hd__nor2_1 (A, B, Y);
  input  A, B;
  output Y;
  assign Y = (~A&~B);
endmodule

module sky130_fd_sc_hd__nor2_2 (A, B, Y);
  input  A, B;
  output Y;
  assign Y = (~A&~B);
endmodule

module sky130_fd_sc_hd__nor2_4 (A, B, Y);
  input  A, B;
  output Y;
  assign Y = (~A&~B);
endmodule

module sky130_fd_sc_hd__nor2_8 (A, B, Y);
  input  A, B;
  output Y;
  assign Y = (~A&~B);
endmodule

module sky130_fd_sc_hd__nor2b_1 (A, B_N, Y);
  input  A, B_N;
  output Y;
  assign Y = (~A&B_N);
endmodule

module sky130_fd_sc_hd__nor2b_2 (A, B_N, Y);
  input  A, B_N;
  output Y;
  assign Y = (~A&B_N);
endmodule

module sky130_fd_sc_hd__nor2b_4 (A, B_N, Y);
  input  A, B_N;
  output Y;
  assign Y = (~A&B_N);
endmodule

module sky130_fd_sc_hd__nor3_1 (A, B, C, Y);
  input  A, B, C;
  output Y;
  assign Y = (~A&~B&~C);
endmodule

module sky130_fd_sc_hd__nor3_2 (A, B, C, Y);
  input  A, B, C;
  output Y;
  assign Y = (~A&~B&~C);
endmodule

module sky130_fd_sc_hd__nor3_4 (A, B, C, Y);
  input  A, B, C;
  output Y;
  assign Y = (~A&~B&~C);
endmodule

module sky130_fd_sc_hd__nor3b_1 (A, B, C_N, Y);
  input  A, B, C_N;
  output Y;
  assign Y = (~A&~B&C_N);
endmodule

module sky130_fd_sc_hd__nor3b_2 (A, B, C_N, Y);
  input  A, B, C_N;
  output Y;
  assign Y = (~A&~B&C_N);
endmodule

module sky130_fd_sc_hd__nor3b_4 (A, B, C_N, Y);
  input  A, B, C_N;
  output Y;
  assign Y = (~A&~B&C_N);
endmodule

module sky130_fd_sc_hd__nor4_1 (A, B, C, D, Y);
  input  A, B, C, D;
  output Y;
  assign Y = (~A&~B&~C&~D);
endmodule

module sky130_fd_sc_hd__nor4_2 (A, B, C, D, Y);
  input  A, B, C, D;
  output Y;
  assign Y = (~A&~B&~C&~D);
endmodule

module sky130_fd_sc_hd__nor4_4 (A, B, C, D, Y);
  input  A, B, C, D;
  output Y;
  assign Y = (~A&~B&~C&~D);
endmodule

module sky130_fd_sc_hd__nor4b_1 (A, B, C, D_N, Y);
  input  A, B, C, D_N;
  output Y;
  assign Y = (~A&~B&~C&D_N);
endmodule

module sky130_fd_sc_hd__nor4b_2 (A, B, C, D_N, Y);
  input  A, B, C, D_N;
  output Y;
  assign Y = (~A&~B&~C&D_N);
endmodule

module sky130_fd_sc_hd__nor4b_4 (A, B, C, D_N, Y);
  input  A, B, C, D_N;
  output Y;
  assign Y = (~A&~B&~C&D_N);
endmodule

module sky130_fd_sc_hd__nor4bb_1 (A, B, C_N, D_N, Y);
  input  A, B, C_N, D_N;
  output Y;
  assign Y = (~A&~B&C_N&D_N);
endmodule

module sky130_fd_sc_hd__nor4bb_2 (A, B, C_N, D_N, Y);
  input  A, B, C_N, D_N;
  output Y;
  assign Y = (~A&~B&C_N&D_N);
endmodule

module sky130_fd_sc_hd__nor4bb_4 (A, B, C_N, D_N, Y);
  input  A, B, C_N, D_N;
  output Y;
  assign Y = (~A&~B&C_N&D_N);
endmodule

module sky130_fd_sc_hd__o2111a_1 (A1, A2, B1, C1, D1, X);
  input  A1, A2, B1, C1, D1;
  output X;
  assign X = (A1&B1&C1&D1)|(A2&B1&C1&D1);
endmodule

module sky130_fd_sc_hd__o2111a_2 (A1, A2, B1, C1, D1, X);
  input  A1, A2, B1, C1, D1;
  output X;
  assign X = (A1&B1&C1&D1)|(A2&B1&C1&D1);
endmodule

module sky130_fd_sc_hd__o2111a_4 (A1, A2, B1, C1, D1, X);
  input  A1, A2, B1, C1, D1;
  output X;
  assign X = (A1&B1&C1&D1)|(A2&B1&C1&D1);
endmodule

module sky130_fd_sc_hd__o2111ai_1 (A1, A2, B1, C1, D1, Y);
  input  A1, A2, B1, C1, D1;
  output Y;
  assign Y = (~A1&~A2)|(~B1)|(~C1)|(~D1);
endmodule

module sky130_fd_sc_hd__o2111ai_2 (A1, A2, B1, C1, D1, Y);
  input  A1, A2, B1, C1, D1;
  output Y;
  assign Y = (~A1&~A2)|(~B1)|(~C1)|(~D1);
endmodule

module sky130_fd_sc_hd__o2111ai_4 (A1, A2, B1, C1, D1, Y);
  input  A1, A2, B1, C1, D1;
  output Y;
  assign Y = (~A1&~A2)|(~B1)|(~C1)|(~D1);
endmodule

module sky130_fd_sc_hd__o211a_1 (A1, A2, B1, C1, X);
  input  A1, A2, B1, C1;
  output X;
  assign X = (A1&B1&C1)|(A2&B1&C1);
endmodule

module sky130_fd_sc_hd__o211a_2 (A1, A2, B1, C1, X);
  input  A1, A2, B1, C1;
  output X;
  assign X = (A1&B1&C1)|(A2&B1&C1);
endmodule

module sky130_fd_sc_hd__o211a_4 (A1, A2, B1, C1, X);
  input  A1, A2, B1, C1;
  output X;
  assign X = (A1&B1&C1)|(A2&B1&C1);
endmodule

module sky130_fd_sc_hd__o211ai_1 (A1, A2, B1, C1, Y);
  input  A1, A2, B1, C1;
  output Y;
  assign Y = (~A1&~A2)|(~B1)|(~C1);
endmodule

module sky130_fd_sc_hd__o211ai_2 (A1, A2, B1, C1, Y);
  input  A1, A2, B1, C1;
  output Y;
  assign Y = (~A1&~A2)|(~B1)|(~C1);
endmodule

module sky130_fd_sc_hd__o211ai_4 (A1, A2, B1, C1, Y);
  input  A1, A2, B1, C1;
  output Y;
  assign Y = (~A1&~A2)|(~B1)|(~C1);
endmodule

module sky130_fd_sc_hd__o21a_1 (A1, A2, B1, X);
  input  A1, A2, B1;
  output X;
  assign X = (A1&B1)|(A2&B1);
endmodule

module sky130_fd_sc_hd__o21a_2 (A1, A2, B1, X);
  input  A1, A2, B1;
  output X;
  assign X = (A1&B1)|(A2&B1);
endmodule

module sky130_fd_sc_hd__o21a_4 (A1, A2, B1, X);
  input  A1, A2, B1;
  output X;
  assign X = (A1&B1)|(A2&B1);
endmodule

module sky130_fd_sc_hd__o21ai_0 (A1, A2, B1, Y);
  input  A1, A2, B1;
  output Y;
  assign Y = (~A1&~A2)|(~B1);
endmodule

module sky130_fd_sc_hd__o21ai_1 (A1, A2, B1, Y);
  input  A1, A2, B1;
  output Y;
  assign Y = (~A1&~A2)|(~B1);
endmodule

module sky130_fd_sc_hd__o21ai_2 (A1, A2, B1, Y);
  input  A1, A2, B1;
  output Y;
  assign Y = (~A1&~A2)|(~B1);
endmodule

module sky130_fd_sc_hd__o21ai_4 (A1, A2, B1, Y);
  input  A1, A2, B1;
  output Y;
  assign Y = (~A1&~A2)|(~B1);
endmodule

module sky130_fd_sc_hd__o21ba_1 (A1, A2, B1_N, X);
  input  A1, A2, B1_N;
  output X;
  assign X = (A1&~B1_N)|(A2&~B1_N);
endmodule

module sky130_fd_sc_hd__o21ba_2 (A1, A2, B1_N, X);
  input  A1, A2, B1_N;
  output X;
  assign X = (A1&~B1_N)|(A2&~B1_N);
endmodule

module sky130_fd_sc_hd__o21ba_4 (A1, A2, B1_N, X);
  input  A1, A2, B1_N;
  output X;
  assign X = (A1&~B1_N)|(A2&~B1_N);
endmodule

module sky130_fd_sc_hd__o21bai_1 (A1, A2, B1_N, Y);
  input  A1, A2, B1_N;
  output Y;
  assign Y = (~A1&~A2)|(B1_N);
endmodule

module sky130_fd_sc_hd__o21bai_2 (A1, A2, B1_N, Y);
  input  A1, A2, B1_N;
  output Y;
  assign Y = (~A1&~A2)|(B1_N);
endmodule

module sky130_fd_sc_hd__o21bai_4 (A1, A2, B1_N, Y);
  input  A1, A2, B1_N;
  output Y;
  assign Y = (~A1&~A2)|(B1_N);
endmodule

module sky130_fd_sc_hd__o221a_1 (A1, A2, B1, B2, C1, X);
  input  A1, A2, B1, B2, C1;
  output X;
  assign X = (A1&B1&C1)|(A2&B1&C1)|(A1&B2&C1)|(A2&B2&C1);
endmodule

module sky130_fd_sc_hd__o221a_2 (A1, A2, B1, B2, C1, X);
  input  A1, A2, B1, B2, C1;
  output X;
  assign X = (A1&B1&C1)|(A2&B1&C1)|(A1&B2&C1)|(A2&B2&C1);
endmodule

module sky130_fd_sc_hd__o221a_4 (A1, A2, B1, B2, C1, X);
  input  A1, A2, B1, B2, C1;
  output X;
  assign X = (A1&B1&C1)|(A2&B1&C1)|(A1&B2&C1)|(A2&B2&C1);
endmodule

module sky130_fd_sc_hd__o221ai_1 (A1, A2, B1, B2, C1, Y);
  input  A1, A2, B1, B2, C1;
  output Y;
  assign Y = (~B1&~B2)|(~A1&~A2)|(~C1);
endmodule

module sky130_fd_sc_hd__o221ai_2 (A1, A2, B1, B2, C1, Y);
  input  A1, A2, B1, B2, C1;
  output Y;
  assign Y = (~B1&~B2)|(~A1&~A2)|(~C1);
endmodule

module sky130_fd_sc_hd__o221ai_4 (A1, A2, B1, B2, C1, Y);
  input  A1, A2, B1, B2, C1;
  output Y;
  assign Y = (~B1&~B2)|(~A1&~A2)|(~C1);
endmodule

module sky130_fd_sc_hd__o22a_1 (A1, A2, B1, B2, X);
  input  A1, A2, B1, B2;
  output X;
  assign X = (A1&B1)|(A2&B1)|(A1&B2)|(A2&B2);
endmodule

module sky130_fd_sc_hd__o22a_2 (A1, A2, B1, B2, X);
  input  A1, A2, B1, B2;
  output X;
  assign X = (A1&B1)|(A2&B1)|(A1&B2)|(A2&B2);
endmodule

module sky130_fd_sc_hd__o22a_4 (A1, A2, B1, B2, X);
  input  A1, A2, B1, B2;
  output X;
  assign X = (A1&B1)|(A2&B1)|(A1&B2)|(A2&B2);
endmodule

module sky130_fd_sc_hd__o22ai_1 (A1, A2, B1, B2, Y);
  input  A1, A2, B1, B2;
  output Y;
  assign Y = (~B1&~B2)|(~A1&~A2);
endmodule

module sky130_fd_sc_hd__o22ai_2 (A1, A2, B1, B2, Y);
  input  A1, A2, B1, B2;
  output Y;
  assign Y = (~B1&~B2)|(~A1&~A2);
endmodule

module sky130_fd_sc_hd__o22ai_4 (A1, A2, B1, B2, Y);
  input  A1, A2, B1, B2;
  output Y;
  assign Y = (~B1&~B2)|(~A1&~A2);
endmodule

module sky130_fd_sc_hd__o2bb2a_1 (A1_N, A2_N, B1, B2, X);
  input  A1_N, A2_N, B1, B2;
  output X;
  assign X = (~A1_N&B1)|(~A2_N&B1)|(~A1_N&B2)|(~A2_N&B2);
endmodule

module sky130_fd_sc_hd__o2bb2a_2 (A1_N, A2_N, B1, B2, X);
  input  A1_N, A2_N, B1, B2;
  output X;
  assign X = (~A1_N&B1)|(~A2_N&B1)|(~A1_N&B2)|(~A2_N&B2);
endmodule

module sky130_fd_sc_hd__o2bb2a_4 (A1_N, A2_N, B1, B2, X);
  input  A1_N, A2_N, B1, B2;
  output X;
  assign X = (~A1_N&B1)|(~A2_N&B1)|(~A1_N&B2)|(~A2_N&B2);
endmodule

module sky130_fd_sc_hd__o2bb2ai_1 (A1_N, A2_N, B1, B2, Y);
  input  A1_N, A2_N, B1, B2;
  output Y;
  assign Y = (~B1&~B2)|(A1_N&A2_N);
endmodule

module sky130_fd_sc_hd__o2bb2ai_2 (A1_N, A2_N, B1, B2, Y);
  input  A1_N, A2_N, B1, B2;
  output Y;
  assign Y = (~B1&~B2)|(A1_N&A2_N);
endmodule

module sky130_fd_sc_hd__o2bb2ai_4 (A1_N, A2_N, B1, B2, Y);
  input  A1_N, A2_N, B1, B2;
  output Y;
  assign Y = (~B1&~B2)|(A1_N&A2_N);
endmodule

module sky130_fd_sc_hd__o311a_1 (A1, A2, A3, B1, C1, X);
  input  A1, A2, A3, B1, C1;
  output X;
  assign X = (A1&B1&C1)|(A2&B1&C1)|(A3&B1&C1);
endmodule

module sky130_fd_sc_hd__o311a_2 (A1, A2, A3, B1, C1, X);
  input  A1, A2, A3, B1, C1;
  output X;
  assign X = (A1&B1&C1)|(A2&B1&C1)|(A3&B1&C1);
endmodule

module sky130_fd_sc_hd__o311a_4 (A1, A2, A3, B1, C1, X);
  input  A1, A2, A3, B1, C1;
  output X;
  assign X = (A1&B1&C1)|(A2&B1&C1)|(A3&B1&C1);
endmodule

module sky130_fd_sc_hd__o311ai_0 (A1, A2, A3, B1, C1, Y);
  input  A1, A2, A3, B1, C1;
  output Y;
  assign Y = (~A1&~A2&~A3)|(~B1)|(~C1);
endmodule

module sky130_fd_sc_hd__o311ai_1 (A1, A2, A3, B1, C1, Y);
  input  A1, A2, A3, B1, C1;
  output Y;
  assign Y = (~A1&~A2&~A3)|(~B1)|(~C1);
endmodule

module sky130_fd_sc_hd__o311ai_2 (A1, A2, A3, B1, C1, Y);
  input  A1, A2, A3, B1, C1;
  output Y;
  assign Y = (~A1&~A2&~A3)|(~B1)|(~C1);
endmodule

module sky130_fd_sc_hd__o311ai_4 (A1, A2, A3, B1, C1, Y);
  input  A1, A2, A3, B1, C1;
  output Y;
  assign Y = (~A1&~A2&~A3)|(~B1)|(~C1);
endmodule

module sky130_fd_sc_hd__o31a_1 (A1, A2, A3, B1, X);
  input  A1, A2, A3, B1;
  output X;
  assign X = (A1&B1)|(A2&B1)|(A3&B1);
endmodule

module sky130_fd_sc_hd__o31a_2 (A1, A2, A3, B1, X);
  input  A1, A2, A3, B1;
  output X;
  assign X = (A1&B1)|(A2&B1)|(A3&B1);
endmodule

module sky130_fd_sc_hd__o31a_4 (A1, A2, A3, B1, X);
  input  A1, A2, A3, B1;
  output X;
  assign X = (A1&B1)|(A2&B1)|(A3&B1);
endmodule

module sky130_fd_sc_hd__o31ai_1 (A1, A2, A3, B1, Y);
  input  A1, A2, A3, B1;
  output Y;
  assign Y = (~A1&~A2&~A3)|(~B1);
endmodule

module sky130_fd_sc_hd__o31ai_2 (A1, A2, A3, B1, Y);
  input  A1, A2, A3, B1;
  output Y;
  assign Y = (~A1&~A2&~A3)|(~B1);
endmodule

module sky130_fd_sc_hd__o31ai_4 (A1, A2, A3, B1, Y);
  input  A1, A2, A3, B1;
  output Y;
  assign Y = (~A1&~A2&~A3)|(~B1);
endmodule

module sky130_fd_sc_hd__o32a_1 (A1, A2, A3, B1, B2, X);
  input  A1, A2, A3, B1, B2;
  output X;
  assign X = (A1&B1)|(A1&B2)|(A2&B1)|(A3&B1)|(A2&B2)|(A3&B2);
endmodule

module sky130_fd_sc_hd__o32a_2 (A1, A2, A3, B1, B2, X);
  input  A1, A2, A3, B1, B2;
  output X;
  assign X = (A1&B1)|(A1&B2)|(A2&B1)|(A3&B1)|(A2&B2)|(A3&B2);
endmodule

module sky130_fd_sc_hd__o32a_4 (A1, A2, A3, B1, B2, X);
  input  A1, A2, A3, B1, B2;
  output X;
  assign X = (A1&B1)|(A1&B2)|(A2&B1)|(A3&B1)|(A2&B2)|(A3&B2);
endmodule

module sky130_fd_sc_hd__o32ai_1 (A1, A2, A3, B1, B2, Y);
  input  A1, A2, A3, B1, B2;
  output Y;
  assign Y = (~A1&~A2&~A3)|(~B1&~B2);
endmodule

module sky130_fd_sc_hd__o32ai_2 (A1, A2, A3, B1, B2, Y);
  input  A1, A2, A3, B1, B2;
  output Y;
  assign Y = (~A1&~A2&~A3)|(~B1&~B2);
endmodule

module sky130_fd_sc_hd__o32ai_4 (A1, A2, A3, B1, B2, Y);
  input  A1, A2, A3, B1, B2;
  output Y;
  assign Y = (~A1&~A2&~A3)|(~B1&~B2);
endmodule

module sky130_fd_sc_hd__o41a_1 (A1, A2, A3, A4, B1, X);
  input  A1, A2, A3, A4, B1;
  output X;
  assign X = (A1&B1)|(A2&B1)|(A3&B1)|(A4&B1);
endmodule

module sky130_fd_sc_hd__o41a_2 (A1, A2, A3, A4, B1, X);
  input  A1, A2, A3, A4, B1;
  output X;
  assign X = (A1&B1)|(A2&B1)|(A3&B1)|(A4&B1);
endmodule

module sky130_fd_sc_hd__o41a_4 (A1, A2, A3, A4, B1, X);
  input  A1, A2, A3, A4, B1;
  output X;
  assign X = (A1&B1)|(A2&B1)|(A3&B1)|(A4&B1);
endmodule

module sky130_fd_sc_hd__o41ai_1 (A1, A2, A3, A4, B1, Y);
  input  A1, A2, A3, A4, B1;
  output Y;
  assign Y = (~A1&~A2&~A3&~A4)|(~B1);
endmodule

module sky130_fd_sc_hd__o41ai_2 (A1, A2, A3, A4, B1, Y);
  input  A1, A2, A3, A4, B1;
  output Y;
  assign Y = (~A1&~A2&~A3&~A4)|(~B1);
endmodule

module sky130_fd_sc_hd__o41ai_4 (A1, A2, A3, A4, B1, Y);
  input  A1, A2, A3, A4, B1;
  output Y;
  assign Y = (~A1&~A2&~A3&~A4)|(~B1);
endmodule

module sky130_fd_sc_hd__or2_0 (A, B, X);
  input  A, B;
  output X;
  assign X = (A)|(B);
endmodule

module sky130_fd_sc_hd__or2_1 (A, B, X);
  input  A, B;
  output X;
  assign X = (A)|(B);
endmodule

module sky130_fd_sc_hd__or2_2 (A, B, X);
  input  A, B;
  output X;
  assign X = (A)|(B);
endmodule

module sky130_fd_sc_hd__or2_4 (A, B, X);
  input  A, B;
  output X;
  assign X = (A)|(B);
endmodule

module sky130_fd_sc_hd__or2b_1 (A, B_N, X);
  input  A, B_N;
  output X;
  assign X = (A)|(~B_N);
endmodule

module sky130_fd_sc_hd__or2b_2 (A, B_N, X);
  input  A, B_N;
  output X;
  assign X = (A)|(~B_N);
endmodule

module sky130_fd_sc_hd__or2b_4 (A, B_N, X);
  input  A, B_N;
  output X;
  assign X = (A)|(~B_N);
endmodule

module sky130_fd_sc_hd__or3_1 (A, B, C, X);
  input  A, B, C;
  output X;
  assign X = (A)|(B)|(C);
endmodule

module sky130_fd_sc_hd__or3_2 (A, B, C, X);
  input  A, B, C;
  output X;
  assign X = (A)|(B)|(C);
endmodule

module sky130_fd_sc_hd__or3_4 (A, B, C, X);
  input  A, B, C;
  output X;
  assign X = (A)|(B)|(C);
endmodule

module sky130_fd_sc_hd__or3b_1 (A, B, C_N, X);
  input  A, B, C_N;
  output X;
  assign X = (A)|(B)|(~C_N);
endmodule

module sky130_fd_sc_hd__or3b_2 (A, B, C_N, X);
  input  A, B, C_N;
  output X;
  assign X = (A)|(B)|(~C_N);
endmodule

module sky130_fd_sc_hd__or3b_4 (A, B, C_N, X);
  input  A, B, C_N;
  output X;
  assign X = (A)|(B)|(~C_N);
endmodule

module sky130_fd_sc_hd__or4_1 (A, B, C, D, X);
  input  A, B, C, D;
  output X;
  assign X = (A)|(B)|(C)|(D);
endmodule

module sky130_fd_sc_hd__or4_2 (A, B, C, D, X);
  input  A, B, C, D;
  output X;
  assign X = (A)|(B)|(C)|(D);
endmodule

module sky130_fd_sc_hd__or4_4 (A, B, C, D, X);
  input  A, B, C, D;
  output X;
  assign X = (A)|(B)|(C)|(D);
endmodule

module sky130_fd_sc_hd__or4b_1 (A, B, C, D_N, X);
  input  A, B, C, D_N;
  output X;
  assign X = (A)|(B)|(C)|(~D_N);
endmodule

module sky130_fd_sc_hd__or4b_2 (A, B, C, D_N, X);
  input  A, B, C, D_N;
  output X;
  assign X = (A)|(B)|(C)|(~D_N);
endmodule

module sky130_fd_sc_hd__or4b_4 (A, B, C, D_N, X);
  input  A, B, C, D_N;
  output X;
  assign X = (A)|(B)|(C)|(~D_N);
endmodule

module sky130_fd_sc_hd__or4bb_1 (A, B, C_N, D_N, X);
  input  A, B, C_N, D_N;
  output X;
  assign X = (A)|(B)|(~C_N)|(~D_N);
endmodule

module sky130_fd_sc_hd__or4bb_2 (A, B, C_N, D_N, X);
  input  A, B, C_N, D_N;
  output X;
  assign X = (A)|(B)|(~C_N)|(~D_N);
endmodule

module sky130_fd_sc_hd__or4bb_4 (A, B, C_N, D_N, X);
  input  A, B, C_N, D_N;
  output X;
  assign X = (A)|(B)|(~C_N)|(~D_N);
endmodule

module sky130_fd_sc_hd__probe_p_8 (A, X);
  input  A;
  output X;
  assign X = (A);
endmodule

module sky130_fd_sc_hd__probec_p_8 (A, X);
  input  A;
  output X;
  assign X = (A);
endmodule

module sky130_fd_sc_hd__sdfbbn_1 (CLK_N, D, RESET_B, SCD, SCE, SET_B, Q, Q_N);
  input  CLK_N, D, RESET_B, SCD, SCE, SET_B;
  output reg  Q;
  output wire Q_N;
  assign Q_N = ~Q;
  always @(negedge CLK_N) begin
    if (RESET_B == 1'b0) begin
      Q <= 1'b0;
    end else if (SET_B == 1'b0) begin
      Q <= 1'b1;
    end else begin
      Q <= (D&~SCE)|(SCD&SCE);
    end
  end
endmodule

module sky130_fd_sc_hd__sdfbbn_2 (CLK_N, D, RESET_B, SCD, SCE, SET_B, Q, Q_N);
  input  CLK_N, D, RESET_B, SCD, SCE, SET_B;
  output reg  Q;
  output wire Q_N;
  assign Q_N = ~Q;
  always @(negedge CLK_N) begin
    if (RESET_B == 1'b0) begin
      Q <= 1'b0;
    end else if (SET_B == 1'b0) begin
      Q <= 1'b1;
    end else begin
      Q <= (D&~SCE)|(SCD&SCE);
    end
  end
endmodule

module sky130_fd_sc_hd__sdfbbp_1 (CLK, D, RESET_B, SCD, SCE, SET_B, Q, Q_N);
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
      Q <= (D&~SCE)|(SCD&SCE);
    end
  end
endmodule

module sky130_fd_sc_hd__sdfrbp_1 (CLK, D, RESET_B, SCD, SCE, Q, Q_N);
  input  CLK, D, RESET_B, SCD, SCE;
  output reg  Q;
  output wire Q_N;
  assign Q_N = ~Q;
  always @(posedge CLK) begin
    if (RESET_B == 1'b0) Q <= 1'b0;
    else Q <= (D&~SCE)|(SCD&SCE);
  end
endmodule

module sky130_fd_sc_hd__sdfrbp_2 (CLK, D, RESET_B, SCD, SCE, Q, Q_N);
  input  CLK, D, RESET_B, SCD, SCE;
  output reg  Q;
  output wire Q_N;
  assign Q_N = ~Q;
  always @(posedge CLK) begin
    if (RESET_B == 1'b0) Q <= 1'b0;
    else Q <= (D&~SCE)|(SCD&SCE);
  end
endmodule

module sky130_fd_sc_hd__sdfrtn_1 (CLK_N, D, RESET_B, SCD, SCE, Q);
  input  CLK_N, D, RESET_B, SCD, SCE;
  output reg  Q;
  always @(negedge CLK_N) begin
    if (RESET_B == 1'b0) Q <= 1'b0;
    else Q <= (D&~SCE)|(SCD&SCE);
  end
endmodule

module sky130_fd_sc_hd__sdfrtp_1 (CLK, D, RESET_B, SCD, SCE, Q);
  input  CLK, D, RESET_B, SCD, SCE;
  output reg  Q;
  always @(posedge CLK) begin
    if (RESET_B == 1'b0) Q <= 1'b0;
    else Q <= (D&~SCE)|(SCD&SCE);
  end
endmodule

module sky130_fd_sc_hd__sdfrtp_2 (CLK, D, RESET_B, SCD, SCE, Q);
  input  CLK, D, RESET_B, SCD, SCE;
  output reg  Q;
  always @(posedge CLK) begin
    if (RESET_B == 1'b0) Q <= 1'b0;
    else Q <= (D&~SCE)|(SCD&SCE);
  end
endmodule

module sky130_fd_sc_hd__sdfrtp_4 (CLK, D, RESET_B, SCD, SCE, Q);
  input  CLK, D, RESET_B, SCD, SCE;
  output reg  Q;
  always @(posedge CLK) begin
    if (RESET_B == 1'b0) Q <= 1'b0;
    else Q <= (D&~SCE)|(SCD&SCE);
  end
endmodule

module sky130_fd_sc_hd__sdfsbp_1 (CLK, D, SCD, SCE, SET_B, Q, Q_N);
  input  CLK, D, SCD, SCE, SET_B;
  output reg  Q;
  output wire Q_N;
  assign Q_N = ~Q;
  always @(posedge CLK) begin
    Q <= (D&~SCE)|(SCD&SCE);
  end
endmodule

module sky130_fd_sc_hd__sdfsbp_2 (CLK, D, SCD, SCE, SET_B, Q, Q_N);
  input  CLK, D, SCD, SCE, SET_B;
  output reg  Q;
  output wire Q_N;
  assign Q_N = ~Q;
  always @(posedge CLK) begin
    Q <= (D&~SCE)|(SCD&SCE);
  end
endmodule

module sky130_fd_sc_hd__sdfstp_1 (CLK, D, SCD, SCE, SET_B, Q);
  input  CLK, D, SCD, SCE, SET_B;
  output reg  Q;
  always @(posedge CLK) begin
    Q <= (D&~SCE)|(SCD&SCE);
  end
endmodule

module sky130_fd_sc_hd__sdfstp_2 (CLK, D, SCD, SCE, SET_B, Q);
  input  CLK, D, SCD, SCE, SET_B;
  output reg  Q;
  always @(posedge CLK) begin
    Q <= (D&~SCE)|(SCD&SCE);
  end
endmodule

module sky130_fd_sc_hd__sdfstp_4 (CLK, D, SCD, SCE, SET_B, Q);
  input  CLK, D, SCD, SCE, SET_B;
  output reg  Q;
  always @(posedge CLK) begin
    Q <= (D&~SCE)|(SCD&SCE);
  end
endmodule

module sky130_fd_sc_hd__sdfxbp_1 (CLK, D, SCD, SCE, Q, Q_N);
  input  CLK, D, SCD, SCE;
  output reg  Q;
  output wire Q_N;
  assign Q_N = ~Q;
  always @(posedge CLK) begin
    Q <= (D&~SCE)|(SCD&SCE);
  end
endmodule

module sky130_fd_sc_hd__sdfxbp_2 (CLK, D, SCD, SCE, Q, Q_N);
  input  CLK, D, SCD, SCE;
  output reg  Q;
  output wire Q_N;
  assign Q_N = ~Q;
  always @(posedge CLK) begin
    Q <= (D&~SCE)|(SCD&SCE);
  end
endmodule

module sky130_fd_sc_hd__sdfxtp_1 (CLK, D, SCD, SCE, Q);
  input  CLK, D, SCD, SCE;
  output reg  Q;
  always @(posedge CLK) begin
    Q <= (D&~SCE)|(SCD&SCE);
  end
endmodule

module sky130_fd_sc_hd__sdfxtp_2 (CLK, D, SCD, SCE, Q);
  input  CLK, D, SCD, SCE;
  output reg  Q;
  always @(posedge CLK) begin
    Q <= (D&~SCE)|(SCD&SCE);
  end
endmodule

module sky130_fd_sc_hd__sdfxtp_4 (CLK, D, SCD, SCE, Q);
  input  CLK, D, SCD, SCE;
  output reg  Q;
  always @(posedge CLK) begin
    Q <= (D&~SCE)|(SCD&SCE);
  end
endmodule

module sky130_fd_sc_hd__sedfxbp_1 (CLK, D, DE, SCD, SCE, Q, Q_N);
  input  CLK, D, DE, SCD, SCE;
  output reg  Q;
  output wire Q_N;
  assign Q_N = ~Q;
  always @(posedge CLK) begin
    Q <= (D&DE&~SCE)|(Q&~DE&~SCE)|(SCD&SCE);
  end
endmodule

module sky130_fd_sc_hd__sedfxbp_2 (CLK, D, DE, SCD, SCE, Q, Q_N);
  input  CLK, D, DE, SCD, SCE;
  output reg  Q;
  output wire Q_N;
  assign Q_N = ~Q;
  always @(posedge CLK) begin
    Q <= (D&DE&~SCE)|(Q&~DE&~SCE)|(SCD&SCE);
  end
endmodule

module sky130_fd_sc_hd__sedfxtp_1 (CLK, D, DE, SCD, SCE, Q);
  input  CLK, D, DE, SCD, SCE;
  output reg  Q;
  always @(posedge CLK) begin
    Q <= (D&DE&~SCE)|(Q&~DE&~SCE)|(SCD&SCE);
  end
endmodule

module sky130_fd_sc_hd__sedfxtp_2 (CLK, D, DE, SCD, SCE, Q);
  input  CLK, D, DE, SCD, SCE;
  output reg  Q;
  always @(posedge CLK) begin
    Q <= (D&DE&~SCE)|(Q&~DE&~SCE)|(SCD&SCE);
  end
endmodule

module sky130_fd_sc_hd__sedfxtp_4 (CLK, D, DE, SCD, SCE, Q);
  input  CLK, D, DE, SCD, SCE;
  output reg  Q;
  always @(posedge CLK) begin
    Q <= (D&DE&~SCE)|(Q&~DE&~SCE)|(SCD&SCE);
  end
endmodule

module sky130_fd_sc_hd__xnor2_1 (A, B, Y);
  input  A, B;
  output Y;
  assign Y = (~A&~B)|(A&B);
endmodule

module sky130_fd_sc_hd__xnor2_2 (A, B, Y);
  input  A, B;
  output Y;
  assign Y = (~A&~B)|(A&B);
endmodule

module sky130_fd_sc_hd__xnor2_4 (A, B, Y);
  input  A, B;
  output Y;
  assign Y = (~A&~B)|(A&B);
endmodule

module sky130_fd_sc_hd__xnor3_1 (A, B, C, X);
  input  A, B, C;
  output X;
  assign X = (~A&~B&~C)|(A&B&~C)|(A&~B&C)|(~A&B&C);
endmodule

module sky130_fd_sc_hd__xnor3_2 (A, B, C, X);
  input  A, B, C;
  output X;
  assign X = (~A&~B&~C)|(A&B&~C)|(A&~B&C)|(~A&B&C);
endmodule

module sky130_fd_sc_hd__xnor3_4 (A, B, C, X);
  input  A, B, C;
  output X;
  assign X = (~A&~B&~C)|(A&B&~C)|(A&~B&C)|(~A&B&C);
endmodule

module sky130_fd_sc_hd__xor2_1 (A, B, X);
  input  A, B;
  output X;
  assign X = (A&~B)|(~A&B);
endmodule

module sky130_fd_sc_hd__xor2_2 (A, B, X);
  input  A, B;
  output X;
  assign X = (A&~B)|(~A&B);
endmodule

module sky130_fd_sc_hd__xor2_4 (A, B, X);
  input  A, B;
  output X;
  assign X = (A&~B)|(~A&B);
endmodule

module sky130_fd_sc_hd__xor3_1 (A, B, C, X);
  input  A, B, C;
  output X;
  assign X = (A&~B&~C)|(~A&B&~C)|(~A&~B&C)|(A&B&C);
endmodule

module sky130_fd_sc_hd__xor3_2 (A, B, C, X);
  input  A, B, C;
  output X;
  assign X = (A&~B&~C)|(~A&B&~C)|(~A&~B&C)|(A&B&C);
endmodule

module sky130_fd_sc_hd__xor3_4 (A, B, C, X);
  input  A, B, C;
  output X;
  assign X = (A&~B&~C)|(~A&B&~C)|(~A&~B&C)|(A&B&C);
endmodule

