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

    wire [3:0] num;
    wire v, error;

    Encoder encoder_inst (
        .Y(dip [7:0]),
        .A(num [2:0]),
        .v(v),
        .error(error)
    );

    assign num[3] = 1'b0;
    Hex_to_7_seg disp (
        .Hex(num),
        .a(a),
        .b(b),
        .c(c),
        .d(d),
        .e(e),
        .f(f),
        .g(g)
    );

    assign {dig3, dig2, dig1, dig0, colon} = v ? error ? 5'b01100 : 5'b00011 :  5'b00001;

endmodule

module Encoder
(
    input wire [7:0] Y,
    output wire [2:0] A,
    output wire v,
    output wire error
);

    assign A[2] = Y[7] | Y[6] | Y[5] | Y[4];
    assign A[1] = Y[7] | Y[6] | Y[3] | Y[2];
    assign A[0] = Y[7] | Y[5] | Y[3] | Y[1];

    assign v = Y[7] | Y[6] | Y[5] | Y[4] | Y[3] | Y[2] | Y[1] | Y[0];
    assign error = (Y[7] & Y[6]) | (Y[7] & Y[5]) | (Y[7] & Y[4]) | (Y[7] & Y[3]) | (Y[7] & Y[2]) | (Y[7] & Y[1]) | (Y[7] & Y[0]) | (Y[6] & Y[5]) | (Y[6] & Y[4]) | (Y[6] & Y[3]) | (Y[6] & Y[2]) | (Y[6] & Y[1]) | (Y[6] & Y[0]) | (Y[5] & Y[4]) | (Y[5] & Y[3]) | (Y[5] & Y[2]) | (Y[5] & Y[1]) | (Y[4] & Y[3]) | (Y[4] & Y[2]) | (Y[4] & Y[1]) | (Y[4] & Y[0]) | (Y[3] & Y[2]) | (Y[3] & Y[1]) | (Y[3] & Y[0]) | (Y[2] & Y[1]) | (Y[2] & Y[0]) | (Y[1] & Y[0]);

endmodule

module Hex_to_7_seg
(
    input wire [3:0] Hex,
    output reg a, b, c, d, e, f, g
);

    always @(Hex) begin
        case(Hex)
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
        endcase
    end

endmodule