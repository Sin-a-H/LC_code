`timescale 1ns / 1ps
`default_nettype none

module top_module
(
    input wire [7:1] Dip,
    input wire [3:0] Key,
    output wire [4:1] LED,
    output wire [1:0] Dig,
    output wire a, b, c, d, e, f, g
);

    wire [3:0] active_key;
    assign active_key = ~Key;

    assign Dig[1:0] = 2'b01;

    wire [3:0] Hex;
    wire [6:0] En_output;
    wire [6:0] T_output;

    Encoder encoder_inst (
        .x(Dip[4:1]),
        .o(En_output)
    );
    Transmission_Line trans_line (
        .x(En_output),
        .N({Dip [7:5], active_key [3:0]}),
        .y(T_output)
    );
    Decoder decoder_inst (
        .xp(T_output),
        .y(LED),
        .c(Hex)
    );
    Hex_to_7_seg disp (.*);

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
			y [i] = x [i] ^ N [i];
		end
	end

    // always @(*) begin
    //     data_out = data_in;
    //     case (1'b1)
    //         key_select[0]: data_out[0] = ~data_in[0];
    //         key_select[1]: data_out[1] = ~data_in[1];
    //         key_select[2]: data_out[2] = ~data_in[2];
    //         key_select[3]: data_out[3] = ~data_in[3];
    //         key_select[4]: data_out[4] = ~data_in[4];
    //         key_select[5]: data_out[5] = ~data_in[5];
    //         key_select[6]: data_out[6] = ~data_in[6];
    //         default: data_out = data_in;
    //     endcase
    // end

endmodule