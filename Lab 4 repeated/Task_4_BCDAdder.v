`timescale 1ns / 1ps
`default_nettype none

module top_module_extended
(
    input wire [3:0] button_mb,         //ACTIVE LOW : lsb  -> rightmost on the board ("mb" is the short form of "main board")
    input wire button_2, button_1,      //ACTIVE HIGH
    input wire [7:0] dip,               //ACTIVE HIGH: lsb  -> rightmost on the board
    output wire [4:0] led_mb,           //ACTIVE HIGH: lsb  -> rightmost on the board ("mb" is the short form of "main board")
    output reg [9:0] led,              //ACTIVE HIGH: lsb  -> downmost on the board
    output reg dig3, dig2, dig1, dig0, //ACTIVE HIGH: dig0 -> rightmost on the board
    output reg a,b,c,d,e,f,g,          //ACTIVE LOW
    output reg colon                   //ACTIVE LOW
);

    wire [4:0] num;
    wire [3:0] hex;
    wire decimal_out;
    wire a_cntlr, b_cntlr, c_cntlr, d_cntlr, e_cntlr, f_cntlr, g_cntlr;

    Adder adder_inst (
        .A(dip[3:0]),
        .B(dip[7:4]),
        .C(num)
    );

    binary2BCD converter (
        .num(num),
        .bcd(hex),
        .decimal(decimal_out)
    );

    Hex_to_7_seg disp (
        .Hex(hex),
        .a(a_cntlr),
        .b(b_cntlr),
        .c(c_cntlr),
        .d(d_cntlr),
        .e(e_cntlr),
        .f(f_cntlr),
        .g(g_cntlr)
    );

    always @(*) begin
        if (dip[3:0] < 4'b1010 & dip[7:4] < 4'b1010) begin
            led[0] = decimal_out;

            {a, b, c, d, e, f, g} = {a_cntlr, b_cntlr, c_cntlr, d_cntlr, e_cntlr, f_cntlr, g_cntlr};

            {dig3, dig2, dig1, dig0, colon} = 5'b00011;
        end else begin
            led[0] = 1'b0;
            {a, b, c, d, e, f, g} = 7'b0110000;
            {dig3, dig2, dig1, dig0, colon} = 5'b00001;

            if (dip[3:0] > 4'b1001)
                dig3 = 1'b1;

            if (dip[7:4] > 4'b1001)
                dig0 = 1'b1;
        end
    end

endmodule

module Adder
(
    input wire [3:0] A,
    input wire [3:0] B,
    output wire [4:0] C
);

    assign C = A + B;

endmodule

module binary2BCD
(
    input wire [4:0] num,
    output reg [3:0] bcd,
    output reg decimal
);

    always @(*) begin
        if (num < 5'b01010) begin
            bcd = num [4:0];
            decimal = 1'b0;
        end else begin
            bcd = num - 5'b01010;
            decimal = 1'b1;
        end
    end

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