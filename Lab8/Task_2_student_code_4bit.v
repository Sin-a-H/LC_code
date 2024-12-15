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

    reg [3:0] hex;

    reg [32:0] trig = 32'd1;
    // reg [32:0] trig = 32'd50_000_00;
    reg [32:0] counter = 32'd0;
    reg [3:0] currentNum = 4'd0;

    always @(posedge clk)begin
        if(counter >= trig)begin
            case (currentNum)
                4'd0: hex <= 4'd4;
                4'd1: hex <= 4'd0;
                4'd2: hex <= 4'd2;
                4'd3: hex <= 4'd1;
                4'd4: hex <= 4'd0;
                4'd5: hex <= 4'd2;
                4'd6: hex <= 4'd6;
                4'd7: hex <= 4'd6;
                4'd8: hex <= 4'd8;
                default: hex <= 4'd14; // Error
            endcase
            if(currentNum == 4'd8) currentNum <= 4'd0;
            else currentNum <= currentNum + 1'b1;
            counter <= 32'b0;
        end
        else
            counter <= counter + 1'b1;
    end

    assign {dig3, dig2, dig1, dig0} = 1'b1111;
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
