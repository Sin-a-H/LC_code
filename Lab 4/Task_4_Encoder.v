`timescale 1ns / 1ps
`default_nettype none

module top_module
(
    input wire [4:1] Dip,
    output wire [7:1] LED
);

    Encoder encoder_inst (
        .x(Dip),
        .o(LED)
    );

endmodule

module Encoder
(
    input wire [3:0] x,
    output wire [6:0] o
);

    wire [2:0] p;

    assign p[0] = x[0] ^ x[1] ^ x[3];
    assign p[1] = x[0] ^ x[2] ^ x[3];
    assign p[2] = x[1] ^ x[2] ^ x[3];

    assign o[6:0] = {
        p[0], p[1], x[1], p[2], x[2], x[3], x[4]
    };

endmodule
