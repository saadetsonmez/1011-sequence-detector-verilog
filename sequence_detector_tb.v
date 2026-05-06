`timescale 1ns/1ps

module sequence_detector_tb;

    reg clk;
    reg reset;
    reg din;
    wire detected;

    sequence_detector uut (
        .clk(clk),
        .reset(reset),
        .din(din),
        .detected(detected)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin
        $dumpfile("sequence_detector.vcd");
        $dumpvars(0, sequence_detector_tb);

        clk = 0;
        reset = 1;
        din = 0;

        #10;
        reset = 0;

        // Test sequence: 1 0 1 1
        #10 din = 1;
        #10 din = 0;
        #10 din = 1;
        #10 din = 1;

        // Some extra bits
        #10 din = 0;
        #10 din = 1;
        #10 din = 0;
        #10 din = 1;
        #10 din = 1;

        #20;
        $finish;
    end

endmodule