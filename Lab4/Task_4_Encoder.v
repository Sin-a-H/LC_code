`timescale 1ns / 1ps
`default_nettype none

module extensionBoard(
    input wire [1:0] Push_button,
    input wire [7:0] DIP_switch,
    output wire a,b,c,d,e,f,g,
    output wire dp,
    output wire [3:0] digs,
    output wire [9:0] LEDs
    ); 


    Encoder encoder_inst (
        .x(DIP_switch[3:0]),
        .o(LEDs[6:0])
    );

endmodule

module Encoder
(
    input wire [0:3] x,
    output wire [0:6] o
);

    wire [0:2] p;

    assign p[0] = x[0] ^ x[1] ^ x[3];
    assign p[1] = x[0] ^ x[2] ^ x[3];
    assign p[2] = x[1] ^ x[2] ^ x[3];

    assign o = {
        p[0], p[1], x[0], p[2], x[1], x[2], x[3]
    };

endmodule
