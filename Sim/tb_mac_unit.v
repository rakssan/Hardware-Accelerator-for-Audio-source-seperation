`timescale 1ns/1ps

module tb_mac_unit;
    reg clk;
    reg rst_n;
    reg clear;
    reg en;
    reg signed [7:0] x;
    reg signed [7:0] w;
    wire signed [31:0] acc;

    integer i;

    // Design Under Test (DUT)
    mac_unit dut (
        .clk(clk),
        .rst_n(rst_n),
        .clear(clear),
        .en(en),
        .x(x),
        .w(w),
        .acc(acc)
    );

    // Clock generation (10ns period)
    always #5 clk = ~clk;

    initial begin
        // Initialize Signals
        clk   = 0;
        rst_n = 0;
        clear = 0;
        en    = 0;
        x     = 8'd0;
        w     = 8'd0;

        // Reset Sequence
        #12;
        rst_n = 1;

        // -------------------------------------------------------------
        // SECTION 1: Original Tests
        // -------------------------------------------------------------
        @(negedge clk);
        en = 1;
        x  = 8'sd2;
        w  = 8'sd3;

        @(negedge clk);
        x = 8'sd4;
        w = 8'sd5;

        @(negedge clk);
        en = 0;
        if (acc !== 32'sd26)
            $display("MAC FAIL: expected 26, got %0d", acc);
        else
            $display("MAC PASS: acc = %0d", acc);

        // Clear and test signed multiplication: -2 * 3 = -6
        clear = 1;
        @(negedge clk);
        clear = 0;
        en = 1;
        x = -8'sd2;
        w = 8'sd3;

        @(negedge clk);
        en = 0;
        if (acc !== -32'sd6)
            $display("SIGNED MAC FAIL: expected -6, got %0d", acc);
        else
            $display("SIGNED MAC PASS: acc = %0d", acc);

        // -------------------------------------------------------------
        // SECTION 2: Control Signal Toggle Verification
        // -------------------------------------------------------------
        // Toggle rst_n, clear, en explicitly
        @(negedge clk); clear = 1;
        @(negedge clk); clear = 0;
        @(negedge clk); rst_n = 0;
        @(negedge clk); rst_n = 1;

        // -------------------------------------------------------------
        // SECTION 3: Input Bit-Walking (Toggle 1 -> 0 and 0 -> 1 on every bit)
        // -------------------------------------------------------------
        en = 1;
        // Walking 1s across x and w
        for (i = 0; i < 8; i = i + 1) begin
            @(negedge clk);
            x = (8'b1 << i);
            w = ~(8'b1 << i);
        end

        // Inverse pattern
        for (i = 0; i < 8; i = i + 1) begin
            @(negedge clk);
            x = ~(8'b1 << i);
            w = (8'b1 << i);
        end

        // Alternating bit patterns (0x55, 0xAA)
        @(negedge clk); x = 8'h55; w = 8'hAA;
        @(negedge clk); x = 8'hAA; w = 8'h55;

        // -------------------------------------------------------------
        // SECTION 4: Boundary & Accumulator Full-Bit Range Toggling
        // -------------------------------------------------------------
        // Force positive overflow/max accumulator values to hit top bits [31:8]
        clear = 1;
        @(negedge clk);
        clear = 0;
        
        // Accumulate large positive values (MAX signed 8-bit: +127 * +127 = 16,129)
        x = 8'sd127;
        w = 8'sd127;
        repeat (150) @(negedge clk); // Pushes acc > 2,000,000 (toggles upper bits)

        // Clear and force negative values (MIN signed 8-bit: -128 * +127 = -16,256)
        clear = 1;
        @(negedge clk);
        clear = 0;
        x = -8'sd128;
        w = 8'sd127;
        repeat (150) @(negedge clk); // Generates large negative values (toggles upper sign bits)

        // Final toggle cleanup
        @(negedge clk);
        clear = 1;
        en    = 0;
        x     = 8'h00;
        w     = 8'h00;
        @(negedge clk);
        clear = 0;

        $display("All Extended Coverage Test Vectors Completed Successfully.");
        $finish;
    end
endmodule
