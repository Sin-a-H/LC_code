`timescale 1ps/1ps
`default_nettype none

module top_module(
    input wire [3:0] button_mb,         //ACTIVE LOW : lsb  -> rightmost on the board ("mb" is the short form of "main board")
    input wire button_2, button_1,      //ACTIVE HIGH
    input wire [7:0] dip,               //ACTIVE HIGH: lsb  -> rightmost on the board
    output wire [4:0] led_mb,           //ACTIVE HIGH: lsb  -> rightmost on the board ("mb" is the short form of "main board")
    output wire [9:0] led,              //ACTIVE HIGH: lsb  -> downmost on the board
    output wire dig3, dig2, dig1, dig0, //ACTIVE HIGH: dig0 -> rightmost on the board
    output wire a,b,c,d,e,f,g,          //ACTIVE LOW
    output wire colon                   //ACTIVE LOW
);

    wire clk = ~button_mb[0];
    wire R_Prime,S_Prime;
    nand(R_Prime,clk,button_1);
    nand(S_Prime,clk,button_2);
    nand(led[0],R_Prime,led[1]);
    nand(led[1],S_Prime,led[0]);

endmodule