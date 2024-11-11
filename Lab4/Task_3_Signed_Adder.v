`timescale 1ns / 1ps
`default_nettype none

module extensionBoard(
   input wire [3:0] button_mb,
    input wire button_2,button_1,
    input wire [0:7] dip,
    output wire [4:0] led_mb,
    output wire [9:0] led,
    output wire dig3,dig2,dig1,dig0,
    output wire a,b,c,d,e,f,g,
    output wire colon
    ); 
    
    wire [3:0] y;
    wire op = button_1;
    assign y[0] = op ^ dip[7];
    assign y[1] = op ^ dip[6];
    assign y[2] = op ^ dip[5];
    assign y[3] = op ^ dip[4];
    wire s1,s2,s3,s4;
    wire c1,c2,c3,_;
    Full_Adder FA1(.a(dip[3]),.b(y[0]),.cin(op),.sum(s1),.cout(c1));
    Full_Adder FA2(.a(dip[2]),.b(y[1]),.cin(c1),.sum(s2),.cout(c2));
    Full_Adder FA3(.a(dip[1]),.b(y[2]),.cin(c2),.sum(s3),.cout(c3));
    Full_Adder FA4(.a(dip[0]),.b(y[3]),.cin(c3),.sum(s4),.cout(_));

    wire w1,w2,w3,w4;
    reg LEDPivot;
    reg digsPivot;
    assign dig3 = digsPivot;
    assign dig2 = 1'b1;
    assign dig1 = 1'b1;
    assign dig0 = 1'b0;
    assign colon = ~w4;
    
    assign led_mb[0] =  LEDPivot;
    Two_To_Mag TTM(.t4(s4),.t3(s3),.t2(s2),.t1(s1),.m4(w4),.m3(w3),.m2(w2),.m1(w1));
    Hex_to_7_seg H7(.Hex({0,w3,w2,w1}),.a(a),.b(b),.c(c),.d(d),.e(e),.f(f),.g(g));
    
    always@(*)
    begin   

        if(op == 0)
        begin
            if(s4 == 0)
            begin
                if(dip[0] == 1 & dip[4] == 1)
                begin
                    LEDPivot = 1;
                end
                else
                begin
                    LEDPivot = 0;
                end
            end
            else if(s4 == 1)
            begin
                if(dip[0] == 0 & dip[4] == 0)
                begin
                    LEDPivot = 1;
                end
                else
                begin
                    LEDPivot = 0;
                end
            end
        end
        else if(op == 1)
        begin
            if(s4 == 0)
            begin
                if(dip[0] == 1 && dip[4] == 0)
                begin
                   LEDPivot = 1;
                end
                else
                begin
                    LEDPivot = 0;
                end
            end
            else if(s4 == 1)
            begin
                if(dip[0] == 0 && dip[4] == 1)
                begin
                    LEDPivot = 1;
                end
                else
                begin
                    LEDPivot = 0;
                end
            end
        end

        if(LEDPivot == 0)
        begin
            digsPivot = 1;
        end
        else if(LEDPivot == 1)
        begin
            digsPivot = 0;
        end

    end

endmodule

module Half_Adder (
    input wire a,b,
    output wire cout,sum
);

    assign sum = a ^ b;
    assign cout = a & b;

endmodule

module Full_Adder(
    input wire a,b,cin,
    output wire cout,sum
 );
    wire ws,wc1,wc2;

    Half_Adder HA1(.sum(ws),.cout(wc1),.a(a),.b(b));
    Half_Adder HA2(.a(ws),.b(cin),.sum(sum),.cout(wc2));
    assign cout = wc1 | wc2;

endmodule

module Hex_to_7_seg
    (
    input wire [3:0] Hex ,
    output reg a,b,c,d,e,f,g
    );
        always @(Hex) begin
        case(Hex)
        0 : {a,b,c,d,e,f,g} = ~(7'b1111110 );
        1 : {a,b,c,d,e,f,g} = ~(7'b0110000 );
        2 : {a,b,c,d,e,f,g} = ~(7'b1101101 );
        3 : {a,b,c,d,e,f,g} = ~(7'b1111001 );
        4 : {a,b,c,d,e,f,g} = ~(7'b0110011 );
        5 : {a,b,c,d,e,f,g} = ~(7'b1011011 );
        6 : {a,b,c,d,e,f,g} = ~(7'b1011111 );
        7 : {a,b,c,d,e,f,g} = ~(7'b1110000 );
        8 : {a,b,c,d,e,f,g} = ~(7'b1111111 );
        9 : {a,b,c,d,e,f,g} = ~(7'b1111011 );
        10 : {a,b,c,d,e,f,g} = ~(7'b1110111 ); // A
        11 : {a,b,c,d,e,f,g} = ~(7'b0011111 ); // B
        12 : {a,b,c,d,e,f,g} = ~(7'b1001110 ); // C
        13 : {a,b,c,d,e,f,g} = ~(7'b0111101 ); // D
        14 : {a,b,c,d,e,f,g} = ~(7'b1001111 ); // E
        15 : {a,b,c,d,e,f,g} = ~(7'b1000111 ); // F
        endcase
        end
endmodule

module Two_To_Mag(
    input wire t4,t3,t2,t1,
    output reg m4,m3,m2,m1
);

    always@(*)
    begin
        if(t4 == 0)
        begin
            m1 = t1;
            m2 = t2;
            m3 = t3;
            m4 = 0;
        end
        else if(t4 == 1)
        begin
            m4 = 1;
            if(t1 == 1 && t2 == 0 && t3 == 0)
            begin
                m1 = 1;
                m2 = 1;
                m3 = 1;
            end
            else if(t1 == 0 && t2 == 1 && t3 == 0)
            begin
                m1 = 0;
                m2 = 1;
                m3 = 1;
            end
            else if(t1 == 1 && t2 == 1 && t3 == 0)
            begin
                m1 = 1;
                m2 = 0;
                m3 = 1;
            end
            else if(t1 == 0 && t2 == 0 && t3 == 1)
            begin
                m1 = 0;
                m2 = 0;
                m3 = 1;
            end
            else if(t1 == 1 && t2 == 0 && t3 == 1)
            begin 
                m1 = 1;
                m2 = 1;
                m3 = 0;
            end
            else if(t1 == 0 && t2 == 1 && t3 == 1)
            begin
                m1 = 0;
                m2 = 1;
                m3 = 0;
            end
            else if(t1 == 1 && t2 == 1 && t3 == 1)
            begin
                m1 = 1;
                m2 = 0;
                m3 = 0;
            end

            end

    end

endmodule