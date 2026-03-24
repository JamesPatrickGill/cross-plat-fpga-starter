module top(
    input  [15:0] sw,
    output [15:0] led
);

    genvar i;
    generate
        for (i = 0; i < 16; i = i + 1) begin : reverse
            assign led[i] = sw[15 - i];
        end
    endgenerate

endmodule
