`timescale 1ns / 1ps
`default_nettype none

module top_module_extended
(
    input wire [3:0] button_mb,         //ACTIVE LOW : lsb  -> rightmost on the board ("mb" is the short form of "main board")
    input wire button_2, button_1,      //ACTIVE HIGH
    input wire [7:0] dip,               //ACTIVE HIGH: lsb  -> rightmost on the board
    output wire [4:0] led_mb,           //ACTIVE HIGH: lsb  -> rightmost on the board ("mb" is the short form of "main board")
    output wire [9:0] led,              //ACTIVE HIGH: lsb  -> downmost on the board
    output wire dig3, dig2, dig1, dig0, //ACTIVE HIGH: dig0 -> rightmost on the board
    output wire a,b,c,d,e,f,g,          //ACTIVE LOW
    output wire colon                   //ACTIVE LOW
);

    Multiplier multiplier_inst (
        .x(dip[3:0]),
        .y(dip[7:4]),
        .a(led[7:0])
    );

endmodule

module Multiplier
(
    input wire [3:0] x,
    input wire [3:0] y,
    output wire [7:0] a
);

    wire [3:0] p0;
    wire [3:0] p1;
    wire [3:0] p2;
    wire [3:0] p3;

    assign p0[3:0] = {4{x[0]}} & y[3:0];
    assign p1[3:0] = {4{x[1]}} & y[3:0];
    assign p2[3:0] = {4{x[2]}} & y[3:0];
    assign p3[3:0] = {4{x[3]}} & y[3:0];

    assign a = {p0} + {p1, 1'b0} + {p2, 2'b00} + {p3, 3'b000};

endmodule
