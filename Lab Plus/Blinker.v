`timescale 1ns / 1ps
module top_module
(
   input wire [3:0] button_mb,         //ACTIVE LOW : lsb  -> rightmost on the board ("mb" is the short form of "main board")
    input wire button_2, button_1,      //ACTIVE HIGH
    input wire [7:0] dip,               //ACTIVE HIGH: lsb  -> rightmost on the board
    input wire clk,
    output wire [4:0] led_mb,           //ACTIVE HIGH: lsb  -> rightmost on the board ("mb" is the short form of "main board")
    output wire [9:0] led,              //ACTIVE HIGH: lsb  -> downmost on the board
    output wire dig3, dig2, dig1, dig0, //ACTIVE HIGH: dig0 -> rightmost on the board
    output wire a,b,c,d,e,f,g,          //ACTIVE LOW
    output wire colon                   //ACTIVE LOW
);

    reg dPivot = 0;
    reg [31:0] counter = 0;
    assign led[0] = dPivot;
    always@(posedge clk)
    begin
          counter  <= counter + 1;
          if(counter == 50_000_001)
          begin
                counter <= 0;
                dPivot = ~dPivot;
              end
    end
    assign led_mb[0] = dPivot;
    assign led[1] = ~dPivot;
endmodule
