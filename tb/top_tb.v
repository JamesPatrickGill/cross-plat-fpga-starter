`timescale 1ns / 1ps

module top_tb;

    reg  [15:0] sw;
    wire [15:0] led;

    top uut (
        .sw(sw),
        .led(led)
    );

    initial begin
        $dumpfile("top_tb.vcd");
        $dumpvars(0, top_tb);

        sw = 16'h0000;
        #10;

        sw = 16'hAAAA;
        #10;

        sw = 16'h5555;
        #10;

        sw = 16'hFFFF;
        #10;

        $finish;
    end

endmodule
