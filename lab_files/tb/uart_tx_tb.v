// ============================================================================
//  uart_tx_tb.v — testbench สำหรับตรวจสอบ uart_tx
//  ---------------------------------------------------------------------------
//  testbench นี้ใช้ได้ทั้งกับ RTL และกับ gate-level netlist
//  เพราะไม่อ้างอิงความหน่วงเวลา (delay) ของเซลล์เลย
//  วิธีตรวจสอบ: ส่งไบต์ออกไป แล้ว "ถอด" (decode) สัญญาณ tx กลับมา
//  ที่จุดกึ่งกลางของแต่ละบิต แล้วเทียบกับค่าที่ส่ง
//
//  การใช้งาน
//    iverilog -g2012 -o sim rtl/uart_tx.v tb/uart_tx_tb.v && vvp sim
//    iverilog -g2012 -o sim rtl/Nangate45_cells.v netlist/uart_tx.v \
//             tb/uart_tx_tb.v && vvp sim
// ============================================================================
`timescale 1ns / 1ps

module uart_tx_tb;

    localparam integer CPB = 87;          // คล็อกต่อหนึ่งบิต (ตรงกับ RTL)
    localparam integer CLK_HALF = 5;      // ครึ่งความเร็วนาฬิกา = 100 MHz
    localparam integer T = CPB * 2 * CLK_HALF;  // หนึ่งบิต = CPB คล็อก เต็ม (นาฬิกา 10 ns)

    reg        clk = 1'b0;
    reg        rst_n = 1'b0;
    reg        tx_start = 1'b0;
    reg  [7:0] tx_data = 8'h00;
    wire       tx, tx_busy, tx_done;

    integer errors = 0;
    reg     start_ok;
    integer tests  = 0;
    reg [7:0]  got;

`ifdef GATE_LEVEL
    // netlist ระดับ gate ไม่มีพารามิเตอร์แล้ว (ถูก "ตรึง" ค่า CLKS_PER_BIT ไว้แล้ว)
    uart_tx dut (
        .clk(clk), .rst_n(rst_n),
        .tx_start(tx_start), .tx_data(tx_data),
        .tx(tx), .tx_busy(tx_busy), .tx_done(tx_done)
    );
`else
    uart_tx #(.CLKS_PER_BIT(CPB)) dut (
        .clk(clk), .rst_n(rst_n),
        .tx_start(tx_start), .tx_data(tx_data),
        .tx(tx), .tx_busy(tx_busy), .tx_done(tx_done)
    );
`endif

    always #(CLK_HALF) clk = ~clk;        // 100 MHz

    // ------------------------------------------------------------------
    // task: ส่งไบต์หนึ่งไบต์ แล้วถอดกลับมาเทียบ
    // ------------------------------------------------------------------
    task send_and_check(input [7:0] value);
        integer i;
        integer guard;
        begin
            // ขับสัญญาณกระตุ้นที่ขอบลง (negedge) ของนาฬิกา
            // เพื่อเลี่ยง race condition ระหว่าง testbench กับ DUT
            @(negedge clk);
            tx_data  = value;
            tx_start = 1'b1;
            @(negedge clk);
            tx_start = 1'b0;

            // จุดอ้างอิงเวลาคือ "ขอบขาขึ้นของบิต START"
            // ซึ่งตรงกับขอบลงของสัญญาณ tx พอดี ใช้เป็นฐานนับทุกบิต
            // (ใช้ fork เพื่อแข่งกับเวลาขาด ไม่ให้ค้างถ้าโมดูลไม่ทำงาน)
            start_ok = 1'b0;
            fork
                begin
                    @(negedge tx);
                    start_ok = 1'b1;
                end
                begin
                    repeat (2000) @(negedge clk);
                end
            join_any
            disable fork;

            if (!start_ok) begin
                $display("  [FAIL] 0x%02h : tx ไม่เคยตก (module ไม่ยอมรับ tx_start)", value);
                errors = errors + 1;
                disable send_and_check;
            end
            // เวลาปัจจุบันคือต้นบิต START พอดี

            // ---- กลางบิต START: ต้องเป็น 0 ----
            #(T / 2);
            if (tx !== 1'b0) begin
                $display("  [FAIL] START bit ของ 0x%02h ไม่ได้เป็น 0", value);
                errors = errors + 1;
            end

            // ---- กลางบิตข้อมูล D0..D7 (LSB มาก่อน) ----
            got = 8'h00;
            for (i = 0; i < 8; i = i + 1) begin
                #(T);
                got[i] = tx;
            end

            // ---- กลางบิต STOP: ต้องเป็น 1 ----
            #(T / 2);
            if (tx !== 1'b1) begin
                $display("  [FAIL] STOP bit ของ 0x%02h ไม่ได้เป็น 1", value);
                errors = errors + 1;
            end

            // ---- เทียบค่า ----
            tests = tests + 1;
            if (got === value) begin
                $display("  [ OK ] ส่ง 0x%02h -> ถอดได้ 0x%02h", value, got);
            end else begin
                $display("  [FAIL] ส่ง 0x%02h -> ถอดได้ 0x%02h", value, got);
                errors = errors + 1;
            end

            guard = 0;
            while (tx_busy !== 1'b0 && guard < 20000) begin
                @(posedge clk);
                guard = guard + 1;
            end
        end
    endtask

    // ------------------------------------------------------------------
    initial begin
        $display("=================================================");
        $display(" UART TX testbench   (CLKS_PER_BIT = %0d)", CPB);
        $display("=================================================");

        // ---- reset ----
        rst_n = 1'b0;
        repeat (4) @(posedge clk);
        rst_n = 1'b1;
        repeat (2) @(posedge clk);

        if (tx !== 1'b1) begin
            $display("  [FAIL] tx ต้องเป็น 1 (idle) หลัง reset");
            errors = errors + 1;
        end
        if (tx_busy !== 1'b0) begin
            $display("  [FAIL] tx_busy ต้องเป็น 0 หลัง reset");
            errors = errors + 1;
        end

        // ---- ชุดทดสอบ ----
        send_and_check(8'h55);      // 0101_0101
        send_and_check(8'hAA);      // 1010_1010
        send_and_check(8'h3C);      // ตัวอักษร '<'  (0011_1100)
        send_and_check(8'h00);      // ค่าขอบเขตต่ำสุด
        send_and_check(8'hFF);      // ค่าขอบเขตสูงสุด
        send_and_check(8'h01);      // LSB มีค่า 1 ทดสอบลำดับบิต

        repeat (10) @(posedge clk);

        $display("=================================================");
        if (errors == 0)
            $display(" ผ่านทั้งหมด: %0d/%0d เคส", tests, tests);
        else
            $display(" ล้มเหลว: %0d ข้อผิดพลาดจาก %0d เคส", errors, tests);
        $display("=================================================");

        if (errors == 0) $finish;
        else              $fatal(1, "UART TX verification FAILED");
    end

    // ---- เฝ้าระวังเวลาแบบไม่จำกัด เพื่อจับการค้าง ----
    initial begin
        #2000000;
        $display("  [FAIL] simulation timeout — โมดูลอาจค้าง");
        $fatal(1, "timeout");
    end

endmodule
