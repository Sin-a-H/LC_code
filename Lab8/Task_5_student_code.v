`timescale 1ns / 1ps
`default_nettype none

module top_module_extended(
    input wire clk,                     //PL clk (Programmable Logic clock) - 50_MHz
    input wire [3:0] button_mb,         //ACTIVE LOW : lsb  -> rightmost on the board ("mb" is the short form of "main board")
    input wire button_2, button_1,      //ACTIVE HIGH
    input wire [7:0] dip,               //ACTIVE HIGH: lsb  -> rightmost on the board
    output wire [4:0] led_mb,           //ACTIVE HIGH: lsb  -> rightmost on the board ("mb" is the short form of "main board")
    output wire [9:0] led,              //ACTIVE HIGH: lsb  -> downmost on the board
    output wire dig3, dig2, dig1, dig0, //ACTIVE HIGH: dig0 -> rightmost on the board
    output wire a,b,c,d,e,f,g,          //ACTIVE LOW
    output wire colon                   //ACTIVE LOW
    );

    reg [35:0] studentCode = 36'h402102668;
    reg [3:0] hex;

    reg [31:0] trig = 32'd100_000_000;
    reg [31:0] counter = 32'd0;

    reg [31:0] trig2 = 32'd100_000;
    reg [31:0] counter2 = 32'd0;

    reg [3:0] currentBit = 4'b0001;
    reg [2:0] currentNum = 3'b101;

    always @(posedge clk)begin

        if(counter2 >= trig2)begin
            counter2 <= 32'b0;

            case (currentBit)
                4'b0001: begin
                    hex <= studentCode [(4 * currentNum + 4) +: 4];
                    currentBit <= 4'b0010;
                end
                4'b0010: begin
                    hex <= studentCode [(4 * currentNum + 8) +: 4];
                    currentBit <= 4'b0100;
                end
                4'b0100: begin
                    hex <= studentCode [(4 * currentNum + 12) +: 4];
                    currentBit <= 4'b1000;
                end
                4'b1000: begin
                    hex <= studentCode [(4 * currentNum + 0) +: 4];
                    currentBit <= 4'b0001;
                end
                default: begin
                    currentBit <= 4'b0001;
                end
            endcase
        end
        else
            counter2 <= counter2 + 1'b1;

        if(counter >= trig)begin
            counter <= 32'b0;
            if (currentNum == 3'b000)
                currentNum = 3'b101;
            else
                currentNum = currentNum - 1;
        end
        else
            counter <= counter + 1'b1;
    end

    assign {dig3, dig2, dig1, dig0} = currentBit;
    Hex_to_7_seg disp (
        .Hex(hex),
        .a(a), .b(b), .c(c), .d(d), .e(e), .f(f), .g(g)
    );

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
