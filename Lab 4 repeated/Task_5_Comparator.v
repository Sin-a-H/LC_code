`timescale 1ns / 1ps
`default_nettype none

module top_module_extended(
    input wire [3:0] button_mb,
    input wire button_2,button_1,
    input wire [7:0] dip,
    output wire [4:0] led_mb,
    output wire [9:0] led,
    output wire dig3,dig2,dig1,dig0,
    output wire a,b,c,d,e,f,g,
    output wire colon  
    ); 
    
    wire [3:0] sum;
    wire cout,overflow;
    Calculator C1(
        .x({dip[0],dip[1],dip[2],dip[3]}),
        .y({dip[4],dip[5],dip[6],dip[7]}),
        .cin(1),
        .sum(sum),
        .cout(cout),
        .overflow(overflow)
        );

    reg pivot1,pivot2,pivot3;
    assign led[0] = pivot1;
    assign led[1] = pivot2;
    assign led[2] = pivot3;
    always@(*)
    begin
        if(sum == 0)
        begin
            pivot1 = 0;
            pivot2 = 0;
            pivot3 = 1;
        end
        else
            begin
            pivot1 = cout;
            pivot3 = 0;
           
        if(dip[0] == 0 && dip[4] == 1)
            pivot2 = 1;
        else if(dip[0] == 1 && dip[4] == 0)
            pivot2 = 0;
        else if(dip[0] == 0 && dip[4] == 0)
            begin
                if(sum[3] == 0)
                    pivot2 = 1;
                else if(sum[3] == 1)
                    pivot2 = 0;
            end
        else if(dip[0] == 1 && dip[4] == 1)
            begin
                if(sum[3] == 1)
                    pivot2 = 0;
                else if(sum[3] == 0)
                    pivot2 = 1;
            end
        end
    end
    
endmodule

module Calculator(
    input wire [3:0] x,
    input wire [3:0] y,
    input wire cin,
    output wire [3:0] sum,
    output wire cout,
    output wire overflow
);

    wire c1,c2,c3,_;
    Full_Adder FA1(.a(x[0]),.b(cin ^ y[0]),.cin(cin),.sum(sum[0]),.cout(c1));
    Full_Adder FA2(.a(x[1]),.b(cin ^ y[1]),.cin(c1),.sum(sum[1]),.cout(c2));
    Full_Adder FA3(.a(x[2]),.b(cin ^ y[2]),.cin(c2),.sum(sum[2]),.cout(c3));
    Full_Adder FA4(.a(x[3]),.b(cin ^ y[3]),.cin(c3),.sum(sum[3]),.cout(cout));
    reg overflowPivot;
    assign overflow = overflowPivot;
    always@(*)
    begin
        if(x[0] ^ cin ^ y[0]) 
            overflowPivot = 0;
        else if( (x[3] == 0 && y[3] == 0 && sum[3] == 0) || (x[3] == 1 && y[3] == 1 && sum[3] == 1))
            overflowPivot = 0;
        else 
            overflowPivot = 1;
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
                m1 = 0;
                m2 = 0;
                m3 = 0;
            end

            end

    end

endmodule