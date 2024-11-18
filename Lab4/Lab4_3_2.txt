`timescale 1ns/1ps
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
        
    assign dig0 = 1;
    assign dig1 = 0;
    assign dig2 = 0;
    assign dig3 = 0;
    assign colon = 1;

    wire s1,s2,s3,cout;
    wire c1,c2;
    Full_Adder FA1(.a(dip[0]),.b(dip[3]),.cin(dip[6]),.sum(s1),.cout(c1));
    Full_Adder FA2(.a(dip[1]),.b(dip[4]),.cin(c1),.sum(s2),.cout(c2));
    Full_Adder FA3(.a(dip[2]),.b(dip[5]),.cin(c2),.sum(s3),.cout(cout));
    // Hex_to_7_seg HS(.Hex[0](s1),.Hex[1](s2),.Hex[2](s3),.Hex[3](cout),.*);
    Hex_to_7_seg HS1({cout,s3,s2,s1},a,b,c,d,e,f,g);

endmodule

module Half_Adder (
    input wire a,b,
    output wire cout,sum
);

    assign sum = a ^ b;
    assign cout = a & b;

endmodule

module Full_Adder(
    input wire a,b,cin,
    output wire  cout,sum
 );
    wire ws,wc1,wc2;

    Half_Adder HA1(.sum(ws),.cout(wc1),.a(a),.b(b));
    Half_Adder HA2(.a(ws),.b(cin),.sum(sum),.cout(wc2));
    assign cout = wc1 | wc2;

endmodule

module Hex_to_7_seg
    (
    input wire [3:0] Hex ,
    output reg a,b,c,d,e,f,g
    );
        always @(Hex) begin
        case(Hex)
        0 : {a,b,c,d,e,f,g} = ~(7'b1111110 );
        1 : {a,b,c,d,e,f,g} = ~(7'b0110000 );
        2 : {a,b,c,d,e,f,g} = ~(7'b1101101 );
        3 : {a,b,c,d,e,f,g} = ~(7'b1111001 );
        4 : {a,b,c,d,e,f,g} = ~(7'b0110011 );
        5 : {a,b,c,d,e,f,g} = ~(7'b1011011 );
        6 : {a,b,c,d,e,f,g} = ~(7'b1011111 );
        7 : {a,b,c,d,e,f,g} = ~(7'b1110000 );
        8 : {a,b,c,d,e,f,g} = ~(7'b1111111 );
        9 : {a,b,c,d,e,f,g} = ~(7'b1111011 );
        10 : {a,b,c,d,e,f,g} = ~(7'b1110111 ); // A
        11 : {a,b,c,d,e,f,g} = ~(7'b0011111 ); // B
        12 : {a,b,c,d,e,f,g} = ~(7'b1001110 ); // C
        13 : {a,b,c,d,e,f,g} = ~(7'b0111101 ); // D
        14 : {a,b,c,d,e,f,g} = ~(7'b1001111 ); // E
        15 : {a,b,c,d,e,f,g} = ~(7'b1000111 ); // F
        endcase
        end
endmodule