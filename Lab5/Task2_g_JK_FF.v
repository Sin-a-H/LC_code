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

    JK_FF ff_inst (
        .Clk(~button_mb[0]),
        .J(button_1),
        .K(button_2),
        .Q(led[0]),
        .Qb(led[1])
    );

endmodule

module JK_FF (
    input wire Clk,
    input wire J,
    input wire K,
    output reg Q,
    output wire Qb
);

    always @(posedge Clk)
        case( {J, K} )
            2'b01: Q <= 1'b0;
            2'b10: Q <= 1'b1;
            2'b11: Q <= Qb;
        endcase

    assign Qb = ~ Q;

endmodule