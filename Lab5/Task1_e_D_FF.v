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

    D_masterSlave_FF d_ff_inst (
        .Clk(button_1),
        .D(button_2),
        .Q(led[0]),
        .Qb(led[1])
    );

endmodule

module D_masterSlave_FF (
    input wire Clk,
    input wire D,
    output wire Q,
    output wire Qb
);

    wire temp;

    D_latch d_inst1 (
        .Clk(Clk),
        .D(D),
        .Q(temp),
        .Qb()
    );

    D_latch d_inst2 (
        .Clk(~Clk),
        .D(temp),
        .Q(Q),
        .Qb(Qb)
    );

endmodule

module D_latch (
    input wire Clk,
    input wire D,
    output wire Q,
    output wire Qb
);

    wire a, b, Db;

    not(Db, D);
    nand(a, D, Clk);
    nand(b, Db, Clk);
    nand(Q, a, Qb);
    nand(Qb, b, Q);

endmodule
