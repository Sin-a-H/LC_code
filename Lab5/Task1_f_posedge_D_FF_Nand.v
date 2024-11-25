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

    D_FF d_inst (
        .Clk(button_1),
        .D(button_2),
        .Q(led[0]),
        .Qb(led[1])
    );

endmodule

module D_FF (
    input wire Clk,
    input wire D,
    output wire Q,
    output wire Qb
);

    wire P1, P2, P3, P4;

    nand(P3, P4, P1);
    nand(P1, P3, Clk);
    nand(P2, P1, P4, Clk);
    nand(P4, P2, D);
    nand(Q, P1, Qb);
    nand(Qb, P2, Q);

endmodule
