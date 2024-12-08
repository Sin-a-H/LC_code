`timescale 1ns / 1ps
`default_nettype none

module top_module(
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
    reg [32:0] trig = 100_000_002;
    reg [32:0] counter = 0;
    reg led_pivot = 0;
    assign led[0] = led_pivot;

    always @(posedge clk)begin
        if(counter == trig)begin
            led_pivot <= ~led_pivot;
            counter <= 0;
        end
        else 
            counter <= counter + 1;
    end

    always @(dip) begin
        case({dip[7],dip[6]})
        2'b00:  trig = 12_500_002;
        2'b01:  trig = 8_333_335;
        2'b10:  trig = 6_250_002;
        2'b11:  trig = 5_000_002;
        endcase
    end

endmodule

