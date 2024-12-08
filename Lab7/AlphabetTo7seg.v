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

    Alphabet_to_7_seg disp (
        .input(dip [5:0]),
        .a(a),
        .b(b),
        .c(c),
        .d(d),
        .e(e),
        .f(f),
        .g(g)
    );

    assign {dig3, dig2, dig1, dig0, colon} = 5'b00011;

endmodule

module Alphabet_to_7_seg
(
    input wire [5:0] input,
    output reg a, b, c, d, e, f, g
);

    always @(input) begin
        case(input)
            0 : {a,b,c,d,e,f,g} = ~(7'b1111110);
            1 : {a,b,c,d,e,f,g} = ~(7'b0110000);
            2 : {a,b,c,d,e,f,g} = ~(7'b1101101);
            3 : {a,b,c,d,e,f,g} = ~(7'b1111001);
            4 : {a,b,c,d,e,f,g} = ~(7'b0110011);
            5 : {a,b,c,d,e,f,g} = ~(7'b1011011);
            6 : {a,b,c,d,e,f,g} = ~(7'b1011111);
            7 : {a,b,c,d,e,f,g} = ~(7'b1110000);
            8 : {a,b,c,d,e,f,g} = ~(7'b1111111);
            9 : {a,b,c,d,e,f,g} = ~(7'b1111011);
            10 : {a,b,c,d,e,f,g} = ~(7'b1110111); // A
            11 : {a,b,c,d,e,f,g} = ~(7'b0011111); // B
            12 : {a,b,c,d,e,f,g} = ~(7'b1001110); // C
            13 : {a,b,c,d,e,f,g} = ~(7'b0111101); // D
            14 : {a,b,c,d,e,f,g} = ~(7'b1001111); // E
            15 : {a,b,c,d,e,f,g} = ~(7'b1000111); // F
            16 : {a,b,c,d,e,f,g} = ~(7'b0000000); // Nothing

            17 : {a,b,c,d,e,f,g} = ~(7'b1110111); // A
            18 : {a,b,c,d,e,f,g} = ~(7'b0011111); // b
            19 : {a,b,c,d,e,f,g} = ~(7'b1001110); // C
            20 : {a,b,c,d,e,f,g} = ~(7'b0111101); // d
            21 : {a,b,c,d,e,f,g} = ~(7'b1001111); // E
            22 : {a,b,c,d,e,f,g} = ~(7'b1000111); // F
            23 : {a,b,c,d,e,f,g} = ~(7'b1011110); // G
            24 : {a,b,c,d,e,f,g} = ~(7'b0010111); // H
            25 : {a,b,c,d,e,f,g} = ~(7'b0010000); // i
            26 : {a,b,c,d,e,f,g} = ~(7'b0111000); // J
            27 : {a,b,c,d,e,f,g} = ~(7'b1010111); // k
            28 : {a,b,c,d,e,f,g} = ~(7'b0001110); // L
            29 : {a,b,c,d,e,f,g} = ~(7'b1010101); // M
            30 : {a,b,c,d,e,f,g} = ~(7'b0010101); // n
            31 : {a,b,c,d,e,f,g} = ~(7'b0011101); // o
            32 : {a,b,c,d,e,f,g} = ~(7'b1100111); // p
            33 : {a,b,c,d,e,f,g} = ~(7'b1110011); // q
            34 : {a,b,c,d,e,f,g} = ~(7'b0000101); // r
            35 : {a,b,c,d,e,f,g} = ~(7'b1011010); // S
            36 : {a,b,c,d,e,f,g} = ~(7'b0001111); // t
            37 : {a,b,c,d,e,f,g} = ~(7'b0111110); // U
            38 : {a,b,c,d,e,f,g} = ~(7'b0101010); // v
            39 : {a,b,c,d,e,f,g} = ~(7'b0101011); // W
            40 : {a,b,c,d,e,f,g} = ~(7'b0110111); // X
            41 : {a,b,c,d,e,f,g} = ~(7'b0111011); // Y
            42 : {a,b,c,d,e,f,g} = ~(7'b1101100); // Z

            default : {a,b,c,d,e,f,g} = ~(7'b0000000); // Nothing
        endcase
    end

endmodule