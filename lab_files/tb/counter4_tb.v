// ============================================================================
//  counter4_tb.v — testbench สำหรับตัวนับ 4 บิต
//  ใช้ได้ทั้งกับ RTL และ gate-level netlist
//  วิธีตรวจ: นับไปตามค่าที่คาดไว้ แล้วตรวจว่านับถูกต้อง
// ============================================================================
`timescale 1ns/1ps

module counter4_tb;

    reg        clk = 1'b0;
    reg        rst_n = 1'b0;
    reg        en = 1'b0;
    reg        up = 1'b1;
    wire [3:0] count;
    wire       carry;

    integer errors = 0;
    integer tests  = 0;

    always #5 clk = ~clk;              // 100 MHz

`ifdef GATE_LEVEL
    counter4 dut (
        .clk(clk), .rst_n(rst_n), .en(en), .up(up),
        .count(count), .carry(carry)
    );
`else
    counter4 dut (
        .clk(clk), .rst_n(rst_n), .en(en), .up(up),
        .count(count), .carry(carry)
    );
`endif

    task check(input [3:0] expected, input string what);
        begin
            tests = tests + 1;
            if (count !== expected) begin
                $display("  [FAIL] %0s : expected %h, got %h", what, expected, count);
                errors = errors + 1;
            end
        end
    endtask

    // ------------------------------------------------------------------
    //  กติกาการตรวจของ testbench นี้
    //  * tick()  : เลื่อนเวลา 1 รอบนาฬิกา แล้วจบที่ "ขอบลง" เสมอ
    //  * step()  : tick() แล้วตรวจค่า
    //  * ดังนั้นหลังจบ step/check ทุกครั้ง เราจะอยู่ที่ขอบลงเสมอ
    //    การเปลี่ยนค่าอินพุตจึงทำได้ทันทีโดยไม่ต้องรอเพิ่ม
    //    (การรอที่ขอบลงเป็นการหนึ่งรอบที่ "เสีย" ไป)
    // ------------------------------------------------------------------
    task tick;
        begin
            @(posedge clk);
            @(negedge clk);
        end
    endtask

    task step(input [3:0] expected, input string what);
        begin
            tick;
            check(expected, what);
        end
    endtask

    initial begin
        $display("=========================================");
        $display(" Counter4 testbench");
        $display("=========================================");

        @(negedge clk);            // จับเวลาให้ตรงกับขอบลง

        // ---- reset ----
        rst_n = 1'b0;  en = 1'b0;  up = 1'b1;
        tick;  tick;
        rst_n = 1'b1;                 // ปลด reset
        tick;
        check(4'h0, "after reset");

        // ---- enable = 0 : ต้องคงค่าเดิมตลอด ----
        tick;  tick;  tick;  tick;  tick;
        check(4'h0, "enable=0 holds value");

        // ---- นับขึ้น 5 ครั้ง (เริ่มที่ 0) ----
        en = 1'b1;  up = 1'b1;
        step(4'h1, "count up 1");
        step(4'h2, "count up 2");
        step(4'h3, "count up 3");
        step(4'h4, "count up 4");
        step(4'h5, "count up 5");

        // ---- นับลง 3 ครั้ง (เริ่มที่ 5) ----
        up = 1'b0;
        step(4'h4, "count down 1");
        step(4'h3, "count down 2");
        step(4'h2, "count down 3");

        // ---- ทดสอบการล้น: นับขึ้น 16 ครั้งจาก 0 ----
        rst_n = 1'b0;  en = 1'b0;
        tick;  tick;
        rst_n = 1'b1;                 // ปลด reset ก่อนตรวจ
        tick;
        check(4'h0, "reset before wrap");
        en = 1'b1;  up = 1'b1;
        step(4'h1, "wrap 1");
        step(4'h2, "wrap 2");
        step(4'h3, "wrap 3");
        step(4'h4, "wrap 4");
        step(4'h5, "wrap 5");
        step(4'h6, "wrap 6");
        step(4'h7, "wrap 7");
        step(4'h8, "wrap 8");
        step(4'h9, "wrap 9");
        step(4'hA, "wrap A");
        step(4'hB, "wrap B");
        step(4'hC, "wrap C");
        step(4'hD, "wrap D");
        step(4'hE, "wrap E");
        step(4'hF, "wrap F");
        step(4'h0, "wrap back to 0");

        // ---- สัญญาณ carry ----
        tests = tests + 1;
        if (carry !== 1'b0) begin
            $display("  [FAIL] carry must be 0 before wrap");
            errors = errors + 1;
        end

        $display("=========================================");
        if (errors == 0)
            $display(" PASS : %0d/%0d cases", tests, tests);
        else
            $display(" FAIL : %0d errors out of %0d cases", errors, tests);
        $display("=========================================");
        if (errors == 0) $finish;
        else              $fatal(1, "counter4 verification FAILED");
    end

    initial begin
        #200000;
        $display("  [FAIL] simulation timeout");
        $fatal(1, "timeout");
    end

endmodule
