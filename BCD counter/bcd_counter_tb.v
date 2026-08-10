`timescale 1ns/1ps

module bcd_counter_tb;

    reg clk;
    reg reset;

    wire [6:0] seg;

    // ---------------------------------------------------------
    // Instantiate BCD Counter
    // Small CLK_DIV for fast simulation
    // ---------------------------------------------------------
    bcd_counter #(
        .CLK_DIV(5)
    ) DUT (
        .clk   (clk),
        .reset (reset),
        .seg   (seg)
    );

    // ---------------------------------------------------------
    // Clock Generation
    // 10 ns clock period
    // ---------------------------------------------------------
    initial begin

        clk = 0;

        forever #5 clk = ~clk;

    end

    // ---------------------------------------------------------
    // Test Sequence
    // ---------------------------------------------------------
    initial begin

        // Apply reset
        reset = 1;

        #20;

        // Release reset
        reset = 0;

        // Allow counter to run
        #500;

        // Reset again
        reset = 1;

        #20;

        reset = 0;

        #100;

        $finish;

    end

    // ---------------------------------------------------------
    // Monitor
    // ---------------------------------------------------------
    initial begin

        $monitor(
            "Time=%0t ns | Reset=%b | BCD=%d | SEG=%b",
            $time,
            reset,
            DUT.bcd,
            seg
        );

    end

endmodule