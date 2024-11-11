`timescale 1ns / 1ps

module top_module
(
    input wire [3:0] button,
    output wire [2:0] LED
);

    wire a, b, c, d;
    assign a = ~button [0];
    assign b = ~button [1];
    assign c = ~button [2];
    assign d = ~button [3];

    assign LED [0] = (~a & ~b & ~c & d) | (~a & b);
    assign LED [1] = (b | c) & ~a;
    assign LED [2] = a;

endmodule
