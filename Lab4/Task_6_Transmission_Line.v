`timescale 1ns / 1ps
`default_nettype none

module extensionBoard(
    input wire [1:0] Push_button,
    input wire [7:0] DIP_switch,
    input wire Key3,Key2,Key1,Key0,
    output wire a,b,c,d,e,f,g,
    output wire dp,
    output wire [3:0] digs,
    output wire [9:0] LEDs
    ); 

    wire [3:0] active_key;
    assign active_key = {~Key3, ~Key2, ~Key1, ~Key0};

    assign digs[3:0] = 4'b0001;

    wire [3:0] Hex;
    wire [6:0] En_output;
    wire [3:0] En_input;
    wire [6:0] T_output;
    wire [6:0] De_input;
    
    assign En_input = {DIP_switch[0], DIP_switch[1], DIP_switch[2], DIP_switch[3]};

    Encoder encoder_inst (
        .x(En_input),
        .o(En_output)
    );

    Transmission_Line trans_line (
        .x(En_output),
        .N({DIP_switch[6:4], active_key[3:0]}),
        .y(T_output)
    );
    
    assign De_input = {T_output[0], T_output[1], T_output[2], T_output[3], T_output[4], T_output[5], T_output[6]};
    
    Decoder decoder_inst (
        .xp(De_input),
        .y(LEDs[3:0]),
        .c(Hex)
    );
    Hex_to_7_seg disp (
        .Hex(Hex),
        .a(a), .b(b), .c(c), .d(d), .e(e), .f(f), .g(g)
    );

endmodule

module Transmission_Line
(
    input wire [6:0] x,
    input wire [6:0] N,
    output reg [6:0] y
);

    integer i;

    always @(*) begin
    	for (i = 0; i < 10; i = i + 1) begin
			y[i] = x[i] ^ N[i];
		end
	end

endmodule


module Encoder
(
    input wire [0:3] x,
    output wire [0:6] o
);

    wire [0:2] p;

    assign p[0] = x[0] ^ x[1] ^ x[3];
    assign p[1] = x[0] ^ x[2] ^ x[3];
    assign p[2] = x[1] ^ x[2] ^ x[3];

    assign o = {
        p[0], p[1], x[0], p[2], x[1], x[2], x[3]
    };

endmodule

module Decoder
(
    input wire [7:1] xp,
    output wire [3:0] y,
    output wire [3:0] c
);

    wire [0:3] x;
    assign x = {
        xp[3], xp[5], xp[6], xp[7]
    };
    wire [0:2] p = {
        xp[1], xp[2], xp[4]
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