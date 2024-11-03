`timescale 1ns / 1ps
module top_module
(
    input wire [3:0] button,
    output wire [4:0] LED
);

    wire a, b, c, d;
    assign a = ~button [0];
    assign b = ~button [1];
    assign c = ~button [2];
    assign d = ~button [3];

    assign LED [0] = (~a & ~b & c & d) | (~a & b & c & d) | (a & ~b & c & ~d) | (a & ~b & c & d) | (a & b & ~c & d) | (a & b & c & ~d) | (a & b & c & d);
    assign LED [1] = (~a & ~b & ~c & ~d) | (~a & ~b & ~c & d) | (~a & ~b & c & ~d) | (~a & ~b & c & d) | (~a & b & ~c & ~d) | (~a & b & c & ~d) | (a & ~b & ~c & d) | (a & ~b & c & d) | (a & b & ~c & ~d) | (a & b & c & ~d);
    assign LED [2] = ~LED [1];
    assign LED [3] = (a | ~b | c | ~d) & (a | ~b | ~c | ~d) & (~a | b | c | d) & (~a | b | ~c | d) & (~a | ~b | c | ~d) & (~a | ~b | ~c | ~d);
    assign LED [4] = (a | b | c | d) & (a | b | c | ~d) & (~a | b | c | ~d) & (~a | ~b | ~c | d);

endmodule
