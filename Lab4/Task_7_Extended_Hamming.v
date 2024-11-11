`timescale 1ns/1ns
`default_nettype none

module top_module(
     input wire [3:0] button_mb,
    input wire button_2,button_1,
    input wire [7:0] dip,
    output wire [4:0] led_mb,
    output wire [9:0] led,
    output wire dig3,dig2,dig1,dig0
    output wire a,b,c,d,e,f,g,
    output wire colon,
    ); 

    wire [0:3] parity;
    wire [0:7] transferedData = {dip[0],dip[1],dip[2],dip[3],dip[4],dip[5],dip[6],dip[7]};
    wire error,doubleError;
    wire [2:0] curraptBit;
    Encoder EN(.data(button_mb),.parity(parity));    
    Decoder DE(.data(transferedData),.error(error),.doubleError(doubleError),.curraptBit(curraptBit));

    assign digs[0] = 1'b1;
    assign digs[1] = doubleError ? 1'b1 : 1'b0;
    assign digs[2] = 1'b0;
    assign digs[3] = 1'b0;

    assign led[7] = doubleError || transferedData[3];
    assign led[6] = doubleError || transferedData[5];
    assign led[5] = doubleError || transferedData[6];
    assign led[4] = doubleError || transferedData[7];

    Hex_to_7_seg HT(
        .Hex({1'b0,curraptBit})
        .a(a),.b(b),.c(c),.d(d),.e(e),.f(f),.g(g)
    );


endmodule

module Encoder
(
    input wire [0:3] data,
    output wire [0:3] parity,
);

    assign parity[0] = data[0] ^ data[1] ^ data[3];
    assign parity[1] = data[0] ^ data[2] ^ data[3];
    assign parity[2] = data[1] ^ data[2] ^ data[3];
    assign parity[3] = data[0] ^ data[1] ^ data[2] ^ data[3] ^ parity[0] ^ parity[1] ^ parity[2];

endmodule

module Decoder
(
    input wire [0:7] data,
    output wire error,
    output wire doubleError,
    output wire [2:0] curraptBit
    // input wire [7:1] xp,
    // output wire [3:0] y,
    // output wire [3:0] c
);

    reg [0:3] checks;
    reg errorReg, doubleErrorReg;
    reg [2:0] curraptBitReg;
    assign error = errorReg;
    assign doubleError = doubleErrorReg;
    assign curraptBit = curraptBitReg;
    always@(*)
    begin
        // p3_p0_p1_x0_p2_x1_x2_x3
        // Each check is 0 if there is no error and is 1 if there is an error.
        checks[0] = data[1] ^ data[3] ^ data[5] ^ data[7];
        checks[1] = data[2] ^ data[3] ^ data[6] ^ data[7];
        checks[2] = data[4] ^ data[5] ^ data[6] ^ data[7];
        checks[3] = data[0] ^ data[1] ^ data[2] ^ data[3] ^ data[4] ^ data[5] ^ data[6] ^ data[7];
        doubleErrorReg = 1'b0;
        errorReg = 1'b0;
        curraptBitReg = 1'b000;
        if( checks[3] == 1 )
            begin
                if(checks[0] == 0 && checks[1] == 0 && checks[2] == 0)
                    errorReg = 1'b0;
                else if(checks[0] == 0 && checks[1] == 0 && checks[2] == 1)
                    errorReg = 1'b0;
                else if(checks[0] == 0 && checks[1] == 1 && checks[2] == 0)
                    errorReg = 1'b0;
                else if(check[0] == 0 && checks[1] == 1 && checks[2] == 1)
                    begin
                        errorReg = 1'b1;
                        curraptBit = 3'b011;
                    end
                else if(checks[0] == 1 && checks[1] == 0 && checks[2] == 0)
                    errorReg = 1'b0;
                else if(checks[0] == 1 && checks[1] == 0 && checks[2] == 1)
                    begin 
                        errorReg = 1'b1;
                        curraptBit = 3'b010;
                    end
                else if(checks[0] == 1 && checks[1] == 1 && checks[2] == 0)
                    begin
                        errorReg = 1'b1;
                        curraptBit = 3'b001
                    end
                else if(checks[0] == 1 && checks[1] == 1 && checks[2] == 1)
                    begin
                        errorReg = 1'b1;
                        curraptBit = 3'b100
                    end
            end
        else if( checks[3] == 0 )
            doubleErrorReg = 1'b1;
    end



    // wire [3:0] x = {
    //     xp[1], xp[2], xp[3], xp[5]
    // };
    // wire [2:0] p = {
    //     xp[4], xp[6], xp[7]
    // };

    // assign c[0] = p[0] ^ x[0] ^ x[1] ^ x[3];
    // assign c[1] = p[1] ^ x[0] ^ x[2] ^ x[3];
    // assign c[2] = p[2] ^ x[1] ^ x[2] ^ x[3];
    // assign c[3] = 1'b0;

    // assign y =
    //     (c [0] == 1'b1 && c [1] == 1'b1 && c [2] == 1'b0)? {~x[0], x[1], x[2], x[3]} :
    //     (c [0] == 1'b1 && c [1] == 1'b0 && c [2] == 1'b1)? {x[0], ~x[1], x[2], x[3]} :
    //     (c [0] == 1'b0 && c [1] == 1'b1 && c [2] == 1'b1)? {x[0], x[1], ~x[2], x[3]} :
    //     (c [0] == 1'b1 && c [1] == 1'b1 && c [2] == 1'b1)? {x[0], x[1], x[2], ~x[3]} :
    //     {x [0], x[1], x[2], x[3]};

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