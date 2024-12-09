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
    reg [4:0] Q;
    wire D;
    assign D = ~Q[0];
    reg [32:0] counter;
    reg [32:0] trig;
    assign led_mb = Q;

    always @(posedge clk)begin
        if(~button_mb[3])begin
            counter <= 0;
            Q <= {5{1'b0}};
            trig <= 100_000_000;
        end
        else if(counter >= trig)begin
            Q <= {D,Q[4:1]};
            counter <= 0;
            if(~button_mb[1]) // DIVIDE PERIOD BY 2 
                trig <= trig >> 1;
            else if(~button_mb[0]) // MULTIPLY PERIOD BY 2
                trig <= trig << 1;
        end
        else
            counter <= counter + 1;
    end
endmodule