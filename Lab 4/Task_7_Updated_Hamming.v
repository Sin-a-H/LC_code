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

    wire [3:0] active_key = ~button_mb;

    assign {dig3, dig2, dig1, dig0} = 4'b0001;

    wire [3:0] Hex;
    wire [7:0] En_output;
    wire [7:0] T_output;

    Encoder encoder_inst (
        .x(active_key),
        .o(En_output)
    );

    Transmission_Line trans_line (
        .x(En_output),
        .N(dip [7:0]),
        .y(T_output)
    );

    Decoder decoder_inst (
        .xp(T_output),
        .y(led[3:0]),
        .error(Hex)
    );
    Hex_to_7_seg disp (
        .Hex(Hex),
        .a(a), .b(b), .c(c), .d(d), .e(e), .f(f), .g(g)
    );

endmodule

module Transmission_Line
(
    input wire [7:0] x,
    input wire [7:0] N,
    output reg [7:0] y
);

    integer i;

    always @(*) begin
    	for (i = 0; i < 8; i = i + 1) begin
			y[i] = x[i] ^ N[i];
		end
	end

endmodule

module Encoder
(
    input wire [0:3] x,
    output wire [7:0] o
);

    wire [0:3] p;

    assign p[0] = p[1] ^ p[2] ^ p[3] ^ x[0] ^ x[1] ^ x[2] ^ x[3];

    assign p[1] = x[0] ^ x[1] ^ x[3];
    assign p[2] = x[0] ^ x[2] ^ x[3];
    assign p[3] = x[1] ^ x[2] ^ x[3];

    assign o = {
        p[0], p[1], p[2], x[0], p[3], x[1], x[2], x[3]
    };

endmodule

module Decoder
(
    input wire [0:7] xp,
    output wire [3:0] y,
    output wire [3:0] error
);

    wire [3:0] c;
    wire [0:3] p = {
        xp[0], xp[1], xp[2], xp[4]
    };
    wire [0:3] x = {
        xp[3], xp[5], xp[6], xp[7]
    };

    assign c[3] = p[0] ^ p[1] ^ p[2] ^ p[3] ^ x[0] ^ x[1] ^ x[2] ^ x[3];

    assign c[0] = p[1] ^ x[0] ^ x[1] ^ x[3];
    assign c[1] = p[2] ^ x[0] ^ x[2] ^ x[3];
    assign c[2] = p[3] ^ x[1] ^ x[2] ^ x[3];

    assign {error, y} =
        (c == 4'b0000 | c == 4'b1000 | c == 4'b1100 | c == 4'b1010 | c == 4'b1001)? {4'b0000, x[0], x[1], x[2], x[3]} :
        (c == 4'b1011)? {4'b0011, ~x[0], x[1], x[2], x[3]} :
        (c == 4'b1101)? {4'b0101, x[0], ~x[1], x[2], x[3]} :
        (c == 4'b1110)? {4'b0110, x[0], x[1], ~x[2], x[3]} :
        (c == 4'b1111)? {4'b0111, x[0], x[1], x[2], ~x[3]} :
        8'b1110_1111;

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