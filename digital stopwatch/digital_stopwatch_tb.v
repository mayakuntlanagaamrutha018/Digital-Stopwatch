`timescale 1ns/1ps

module digital_stopwatch_tb;

    reg clk;
    reg reset;
    reg start;
    reg stop;

    wire [6:0] seg;
    wire [3:0] an;

    // ---------------------------------------------------------
    // DUT
    // ---------------------------------------------------------
    digital_stopwatch #(
        .CLK_DIV(5)
    ) DUT (
        .clk   (clk),
        .reset (reset),
        .start (start),
        .stop  (stop),
        .seg   (seg),
        .an    (an)
    );

    // ---------------------------------------------------------
    // CLOCK
    // 10 ns period
    // ---------------------------------------------------------
    initial begin
        clk = 0;

        forever #5 clk = ~clk;
    end

    // ---------------------------------------------------------
    // TEST SEQUENCE
    // ---------------------------------------------------------
    initial begin

        // Initial state
        reset = 1;
        start = 0;
        stop  = 0;

        #20;

        // Release reset
        reset = 0;

        // -----------------------------------------
        // START stopwatch
        // -----------------------------------------
        #10;
        start = 1;

        #10;
        start = 0;

        // Let stopwatch run
        #250;

        // -----------------------------------------
        // STOP stopwatch
        // -----------------------------------------
        stop = 1;

        #10;
        stop = 0;

        // Keep stopped
        #100;

        // -----------------------------------------
        // START again
        // -----------------------------------------
        start = 1;

        #10;
        start = 0;

        // Run again
        #150;

        // -----------------------------------------
        // RESET
        // -----------------------------------------
        reset = 1;

        #20;

        reset = 0;

        #50;

        $finish;

    end

    // ---------------------------------------------------------
    // MONITOR
    // ---------------------------------------------------------
    initial begin

        $monitor(
            "Time=%0t ns | Reset=%b | Start=%b | Stop=%b | Running=%b | Seconds=%02d | AN=%b | SEG=%b",
            $time,
            reset,
            start,
            stop,
            DUT.running,
            DUT.seconds,
            an,
            seg
        );

    end

endmodule
