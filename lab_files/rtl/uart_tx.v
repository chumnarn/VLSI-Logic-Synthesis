// ============================================================================
//  uart_tx.v — ตัวส่งข้อมูลอนุกรม UART (UART Transmitter)
//  ---------------------------------------------------------------------------
//  โครงการ Capstone ของคู่มือ "VLSI Logic Synthesis"
//
//  สเปก
//  -----
//   * ส่งข้อมูล 8 บิต ไม่มี parity แบบ 8N1
//     frame = [ START=0 ][ D0..D7 LSB มาก่อน ][ STOP=1 ]
//   * LSB มาก่อน (little-endian) ตามมาตรฐาน UART
//   * ส่งข้อมูล 1 ไบต์ต่อครั้ง ใช้ tx_start เป็นสัญญาณเริ่ม (1 รอบคล็อก)
//     tx_data ต้องนำเสนอให้เสร็จก่อนขอบขึ้นของ tx_start
//   * tx_busy = 1 ระหว่างกำลังส่ง  tx_done = 1 เป็นรอบเดียวเมื่อส่งเสร็จ
//   * tx เป็นสัญญาณระดับสูงเมื่อว่าง (idle high) ตามมาตรฐาน UART
//
//  พารามิเตอร์
//  ----------
//   CLKS_PER_BIT = จำนวนคล็อกต่อหนึ่งบิต
//                 115200 bps ที่นาฬิกา 10 MHz  ->  86.8  ->  ใช้ 87
//                  9600 bps ที่นาฬิกา 50 MHz   -> 5208
//
//  หมายเหตุเชิงออกแบบ
//  -------------------
//   * ตัวนับ clk_cnt เป็นตัวนับขึ้นแบบ synchronous ไม่มี reset แยก
//     ซึ่งตั้งใจให้เครื่องมือสังเคราะห์ตัดสินใจย้ายฟล็อปได้เอง (retiming)
//   * ใช้ one-hot style state register เพื่อให้ decode logic สั้นลง
//   * ทุก always block ใช้ @(posedge clk) เท่านั้น ไม่มี latch โดยไม่ตั้งใจ
// ============================================================================
`timescale 1ns / 1ps

module uart_tx #(
    parameter integer CLKS_PER_BIT = 87
) (
    input  wire       clk,
    input  wire       rst_n,      // reset แบบ synchronous, active-low
    input  wire       tx_start,   // 1 รอบคล็อก = เริ่มส่ง tx_data
    input  wire [7:0] tx_data,    // ข้อมูลที่จะส่ง
    output reg        tx,         // สายสัญญาณส่งออก (idle = 1)
    output reg        tx_busy,    // 1 = กำลังส่ง
    output reg        tx_done     // 1 รอบคล็อกเมื่อส่งครบ
);

    // ---- ทะเบียนสถานะ ----
    localparam [2:0] S_IDLE  = 3'b001;
    localparam [2:0] S_START = 3'b010;
    localparam [2:0] S_DATA  = 3'b100;
    localparam [2:0] S_STOP  = 3'b000;   // ใช้ one-hot เพื่อลดวงจร decode

    reg [2:0]  state;
    reg [15:0] clk_cnt;
    reg [2:0]  bit_idx;
    reg [7:0]  shreg;

    // ค่าคงที่สำหรับเปรียบเทียบในเงื่อนไข — ช่วยให้เครื่องมือสังเคราะห์
    // เปลี่ยน 16'hFFFF เป็นนิยามแบบพารามิเตอร์ที่แท้จริง
    wire [15:0] CPB_M1 = CLKS_PER_BIT[15:0] - 16'd1;

    always @(posedge clk) begin
        if (!rst_n) begin
            state   <= S_IDLE;
            clk_cnt <= 16'd0;
            bit_idx <= 3'd0;
            shreg   <= 8'd0;
            tx      <= 1'b1;
            tx_busy <= 1'b0;
            tx_done <= 1'b0;
        end else begin
            tx_done <= 1'b0;              // pulse 1 รอบคล็อก

            case (state)
                // -------------------------------------------------
                S_IDLE: begin
                    tx      <= 1'b1;
                    tx_busy <= 1'b0;
                    if (tx_start) begin
                        shreg   <= tx_data;
                        bit_idx <= 3'd0;
                        clk_cnt <= 16'd0;
                        state   <= S_START;
                        tx_busy <= 1'b1;
                    end
                end

                // -------------------------------------------------
                // บิต START: ต้องค้างระดับ LOW ครบ CLKS_PER_BIT คล็อก
                S_START: begin
                    tx <= 1'b0;
                    if (clk_cnt == CPB_M1) begin
                        clk_cnt <= 16'd0;
                        tx      <= shreg[0];     // D0 ออกไปพร้อมกัน
                        bit_idx <= 3'd0;
                        state   <= S_DATA;
                    end else begin
                        clk_cnt <= clk_cnt + 16'd1;
                    end
                end

                // -------------------------------------------------
                // บิตข้อมูล D0..D7
                S_DATA: begin
                    if (clk_cnt == CPB_M1) begin
                        clk_cnt <= 16'd0;
                        if (bit_idx == 3'd7) begin
                            state <= S_STOP;
                            tx    <= 1'b1;        // เตรียมบิต STOP
                        end else begin
                            shreg   <= shreg >> 1; // เลื่อนข้อมูล
                            tx      <= shreg[1];
                            bit_idx <= bit_idx + 3'd1;
                        end
                    end else begin
                        clk_cnt <= clk_cnt + 16'd1;
                    end
                end

                // -------------------------------------------------
                // บิต STOP: ต้องค้างระดับ HIGH อย่างน้อยหนึ่งบิต
                S_STOP: begin
                    tx <= 1'b1;
                    if (clk_cnt == CPB_M1) begin
                        clk_cnt <= 16'd0;
                        tx_busy <= 1'b0;
                        tx_done <= 1'b1;
                        state   <= S_IDLE;
                    end else begin
                        clk_cnt <= clk_cnt + 16'd1;
                    end
                end

                // -------------------------------------------------
                default: state <= S_IDLE;   // กู้คืนสถานะที่ไม่ควรเกิด
            endcase
        end
    end

endmodule
