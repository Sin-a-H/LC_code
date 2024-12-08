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

    reg [4:0] Q = {1'b1,1'b0,1'b0,1'b0,1'b0};
    reg [1:0] mode = 2'b00;
    wire clk_local;
    wire D;
    assign D = Q[0];
    assign led_mb = Q;
    assign led[1:0] = mode;
    Freq_Converter FC(.mode(mode),.clk_in(clk),.clk_out(clk_local));

    always @(posedge clk_local)begin
        if(mode == 2'b11)
            Q <= {5{1'b1}};
        else
            Q <= {D,Q[4:1]};
    end

    always @(posedge button_1, posedge button_2)begin
        if(button_2 || (button_1 && !Q[2]))begin
            mode <= 2'b00;
            Q = {1'b1,1'b0,1'b0,1'b0,1'b0};
        end
        else if(button_1 && Q[2] && mode != 2'b11 )begin
            mode <= mode + 1;
           Q = {1'b1,1'b0,1'b0,1'b0,1'b0};
        end
    end

endmodule

module Freq_Converter(
    input wire [1:0] mode,
    input wire clk_in,
    output reg clk_out
);

    reg [32:0] counter = 0;
    reg [32:0] trig = 100_000_000;
    // clk_out = 1'b0;

    always @(posedge clk_in)begin
        if( counter == trig && mode != 2'b11 )begin
            clk_out <= ~clk_out;
            counter <= 0;
        end
        else 
            counter <= counter + 1;
    end

    always @(mode)begin
        case(mode)
        2'b00: begin 
            trig = 100_000_000;
            counter = 0;
        end
        2'b01: begin 
            trig = 50_000_000;
            counter = 0;
        end
        2'b10: begin 
            trig = 25_000_000;
            counter = 0;
        end
        endcase
    end

endmodule