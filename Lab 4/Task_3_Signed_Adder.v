`timescale 1ns / 1ps
`default_nettype 

module extensionBoard(
    input wire [1:0] Push_button,
    input wire [7:0] DIP_switch,
    output wire a,b,c,d,e,f,g,
    output wire dp,
    output wire [3:0] digs,
    output wire [9:0] LEDs
    ); 
    
    wire [3:0] y;
    assign y[0] = ~DIP_switch[0];
    assign y[1] = ~DIP_switch[1];
    assign y[2] = ~DIP_switch[2];
    assign y[3] = ~DIP_switch[3];

    wire s1,s2,s3,s4;
    wire c1,c2,c3,_;
    Full_Adder FA1(.a(DIP_switch[0]),.b(y[0]),.cin(op),.sum(s1),.cout(c1));
    Full_Adder FA2(.a(DIP_switch[1]),.b(y[1]),.cin(c1),.sum(s2),.cout(c2));
    Full_Adder FA3(.a(DIP_switch[2]),.b(y[2]),.cin(c3),.sum(s3),.cout(c3));
    Full_Adder FA4(.a(DIP_switch[3]),.b(y[3]),.cin(c4),.sum(s4),.cout(_));

    always@(*)
    begin   

        if(op == 0)
        begin
            if(s4 == 0)
            begin
                if(DIP_switch[3] == 1 & DIP_switch[7] == 1)
                begin
                    LED[0] = 1;
                end
            end
            else if(s4 == 1)
            begin
                if(DIP_switch[3] == 0 & DIP_switch[7] == 0)
                begin
                    LED[0] == 1;
                end
            end
        end
        else if(op == 1)
        begin
            if(s4 == 0)
            begin
                if(DIP_switch[3] == 1 && DIP_switch[7] == 0)
                begin
                    LED[0] = 1;
                end
            end
            else if(s4 == 1)
            begin
                if(DIP_switch[3] == 0 && DIP_switch[7] == 1)
                begin
                    LED[0] = 1;
                end
            end
        end

        if(LED[0] == 0)
        begin
            wire m1,m2,m3,m4;
            Two_To_Mag TTM(.t1(s1),.t2(s2),.t3(s3),.t4(s4),.*)
            if(m4 == 1)
            begin
                dp = 0;
            end
            digs[0] = 1;
            digs[1] = 0;
            digs[2] = 0;
            digs[3] = 0;
            Hex_to_7_seg(.HEX[0](m1),.HEX[1](m2),.HEX[2](m3),.HEX[3](0),.a(a),.b(b),.c(c),.d(d),.e(e),.f(f),.g(g))
        end

    end

endmodule

module Half_Adder (
    input a,b,
    output cout,sum
);

    assign sum = a ^ b;
    assign cout = a & b;

endmodule

module Full_Adder(
    input a,b,cin,
    output cout,sum
 );
    wire ws,wc1,wc2;

    Half_Adder HA1(.sum(ws),.cout(wc1),.a(a),.b(b));
    Half_Adder HA2(.a(ws),.b(cin).sum(sum),.cout(wc2));
    assign cout = wc1 | wc2;

endmodule

module Hex_to_7_seg
    (
    input wire [3:0] Hex ,
    output reg a,b,c,d,e,f,g
    );
        always @(Hex) begin
        case(Hex)
        0 : {a,b,c,d,e,f,g} = ~(7' b1111110 );
        1 : {a,b,c,d,e,f,g} = ~(7' b0110000 );
        2 : {a,b,c,d,e,f,g} = ~(7' b1101101 );
        3 : {a,b,c,d,e,f,g} = ~(7' b1111001 );
        4 : {a,b,c,d,e,f,g} = ~(7' b0110011 );
        5 : {a,b,c,d,e,f,g} = ~(7' b1011011 );
        6 : {a,b,c,d,e,f,g} = ~(7' b1011111 );
        7 : {a,b,c,d,e,f,g} = ~(7' b1110000 );
        8 : {a,b,c,d,e,f,g} = ~(7' b1111111 );
        9 : {a,b,c,d,e,f,g} = ~(7' b1111011 );
        10 : {a,b,c,d,e,f,g} = ~(7' b1110111 ); // A
        11 : {a,b,c,d,e,f,g} = ~(7' b0011111 ); // B
        12 : {a,b,c,d,e,f,g} = ~(7' b1001110 ); // C
        13 : {a,b,c,d,e,f,g} = ~(7' b0111101 ); // D
        14 : {a,b,c,d,e,f,g} = ~(7' b1001111 ); // E
        15 : {a,b,c,d,e,f,g} = ~(7' b1000111 ); // F
        endcase
        end
endmodule

module Two_To_Mag(
    input t1,t2,t3,t4,
    output reg m1,m2,m3,m4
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
                m1 = 0;
                m2 = 0;
                m3 = 0;
            end

            end

        end
    end

endmodule