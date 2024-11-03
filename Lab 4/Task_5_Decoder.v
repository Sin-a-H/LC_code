`timescale 1ns / 1ps
`default_nettype none

module top_module
(
    input wire [7:1] Dip,
    output wire [4:1] LED,
    output wire a, b, c, d, e, f, g
);

    wire [3:0] Hex;

    Decoder decoder_inst (
        .xp(Dip),
        .y(LED),
        .c(Hex)
    );
    Hex_to_7_seg disp (.*);

endmodule

module Decoder
(
    input wire [7:1] xp,
    output wire [3:0] y,
    output wire [3:0] c
);

    wire [3:0] x = {
        xp[1], xp[2], xp[3], xp[5]
    };
    wire [2:0] p = {
        xp[4], xp[6], xp[7]
    };

    assign c[0] = p[0] ^ x[0] ^ x[1] ^ x[3];
    assign c[1] = p[1] ^ x[0] ^ x[2] ^ x[3];
    assign c[2] = p[2] ^ x[1] ^ x[2] ^ x[3];
    assign c[3] = 1'b0;

    assign y =
        (c [0] == 1'b1 && c [1] == 1'b1 && c [2] == 1'b0)? {~x[0], x[1], x[2], x[3]} :
        (c [0] == 1'b1 && c [1] == 1'b0 && c [2] == 1'b1)? {x[0], ~x[1], x[2], x[3]} :
        (c [0] == 1'b0 && c [1] == 1'b1 && c [2] == 1'b1)? {x[0], x[1], ~x[2], x[3]} :
        (c [0] == 1'b1 && c [1] == 1'b1 && c [2] == 1'b1)? {x[0], x[1], x[2], ~x[3]} :
        {x [0], x[1], x[2], x[3]};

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