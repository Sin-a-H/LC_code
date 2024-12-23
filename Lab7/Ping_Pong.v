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
    reg direction;
    reg D;

    assign led_mb = Q;

    reg [32:0] trig = 25_000_000;
    reg [32:0] counter = 0;

    reg [31:0] trig2 = 32'd100_000;
    reg [31:0] counter2 = 32'd0;

    reg [3:0] p1_score = 3'b0;
    reg [3:0] p2_score = 3'b0;

    reg [3:0] hex;
    reg [3:0] currentBit = 4'b0001;

    always @(posedge clk)begin

        if(~button_mb[3])begin
            trig <= 25_000_000;
            counter = 0;

            Q <= {1'b1,1'b0,1'b0,1'b0,1'b0};
            direction <= 1'b0;

            p1_score <= 0;
            p2_score <= 0;
        end

        if(counter2 >= trig2)begin
            counter2 <= 32'b0;

            case (currentBit)
                4'b0001: begin
                    hex <= p1_score;
                    currentBit <= 4'b1000;
                end
                4'b1000: begin
                    hex <= p2_score;
                    currentBit <= 4'b0001;
                end
                default: begin
                    currentBit <= 4'b0001;
                end
            endcase
        end
        else
            counter2 <= counter2 + 1'b1;

        if( counter >= trig )begin
            counter <= 0;

            if(Q[0] && direction == 1'b0)begin
                if(button_2) begin
                    direction <= 1'b1;
                end
                if(~button_2) begin
                    p1_score <= p1_score + 1;
                    trig <= trig - 10_000;
                    Q <= {1'b1,1'b0,1'b0,1'b0,1'b0};
                    direction <= 1'b0;
                end
            end

            else if(Q[4] && direction == 1'b1)begin
                if(button_1) begin
                    direction <= 1'b0;
                end
                if(~button_1) begin
                    p2_score <= p2_score + 1;
                    trig <= trig - 10_000;
                    Q <= {1'b0,1'b0,1'b0,1'b0,1'b1};
                    direction <= 1'b1;
                end
            end

            else begin
                if(direction == 1'b0) begin
                    D <= Q[0];
                    Q <= {D,Q[4:1]};
                end
                else begin
                    D <= Q[4];
                    Q <= {Q[3:0],D};
                end
            end
        end
        else
            counter <= counter + 1;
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