`timescale 1ns/1ps
`default_nettype none

module top_module(
    input wire [1:0] Push_button,
    input wire [7:0] DIP_switch,
    output wire a,b,c,d,e,f,g,
    output wire dp,
    output wire [3:0] digs,
    output wire [9:0] LEDs
    ); 
    
    assign digs[0] = 0;
    assign digs[1] = 0;
    assign digs[2] = 0;
    assign digs[3] = 1;
    assign dp = 0;

    wire s1,s2,s3,cout;
    wire c1,c2;
    Full_Adder FA1(.a(DIP_switch[0]),.b(DIP_switch[3]),.cin(DIP_switch[6]),.sum(s1),.cout(c1));
    Full_Adder FA2(.a(DIP_switch[1]),.b(DIP_switch[4]),.cin(c1),.sum(s2),.cout(c2));
    Full_Adder FA3(.a(DIP_switch[2]),.b(DIP_switch[5]),.cin(c2),.sum(s3),.cout(cout));
    // Hex_to_7_seg HS(.Hex[0](s1),.Hex[1](s2),.Hex[2](s3),.Hex[3](cout),.*);
    Hex_to_7_seg HS1({s1,s2,s3,cout},a,b,c,d,e,f,g);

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