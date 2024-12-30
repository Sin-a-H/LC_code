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
    reg [3:0] currentBit = 4'b0001;

    reg startStop = 1'b1;
    reg direction = 1'b1;

    wire clk10Hz;

    clocking_wizard Cntrler (
        .clk_in(clk),
        .clk_out(clk10Hz)
    );

    wire DoneC1;
    wire [3:0] outC1;

    counter C1 (
        .clk_in(clk10Hz),
        .rst(~button_mb[0]),
        .S(4'b0000),
        .N(4'b1001),
        .Enable(startStop),
        .direction(direction),
        .M(outC1),
        .Done(DoneC1)
    );

    wire DoneC2;
    wire [3:0] outC2;

    counter C2 (
        .clk_in(clk10Hz),
        .rst(~button_mb[0]),
        .S(4'b0000),
        .N(4'b1001),
        .Enable(DoneC1),
        .direction(direction),
        .M(outC2),
        .Done(DoneC2)
    );

    wire DoneC3;
    wire [3:0] outC3;

    counter C3 (
        .clk_in(clk10Hz),
        .rst(~button_mb[0]),
        .S(4'b0000),
        .N(4'b0101),
        .Enable(DoneC2 && DoneC1),
        .direction(direction),
        .M(outC3),
        .Done(DoneC3)
    );

    wire [3:0] outC4;

    counter C4 (
        .clk_in(clk10Hz),
        .rst(~button_mb[0]),
        .S(dip[2:0]),
        .N(4'b1001),
        .Enable(DoneC3 && DoneC2 && DoneC1),
        .direction(direction),
        .M(outC4),
        .Done()
    );

    assign {dig3, dig2, dig1, dig0} = currentBit;
    Hex_to_7_seg disp (
        .Hex(hex),
        .a(a), .b(b), .c(c), .d(d), .e(e), .f(f), .g(g)
    );

    assign led[1:0] = {direction, startStop};

    // reg [31:0] trig = 32'd100_000;
    reg [31:0] trig = 32'd90_000;
    reg [31:0] counter = 32'd0;

    always @(posedge clk)begin
        if (~button_mb[3]) startStop <= ~startStop;
        if (~button_mb[2]) direction <= ~direction;

        if(counter >= trig)begin
            counter <= 32'b0;

            case (currentBit)
                4'b0001: begin
                    hex <= outC2;
                    currentBit <= 4'b0010;
                end
                4'b0010: begin
                    hex <= outC3;
                    currentBit <= 4'b0100;
                end
                4'b0100: begin
                    hex <= outC4;
                    currentBit <= 4'b1000;
                end
                4'b1000: begin
                    hex <= outC1;
                    currentBit <= 4'b0001;
                end
                default: begin
                    currentBit <= 4'b0001;
                end
            endcase
        end
        else
            counter <= counter + 1'b1;
    end


endmodule

module clocking_wizard (
    input wire clk_in,
    output wire clk_out
);

    // reg [31:0] trig = 32'd5_000_000;
    reg [31:0] trig = 32'd4_500_000;
    reg [31:0] counter = 32'd0;

    reg clk_pivot = 1'b0;
    assign clk_out = clk_pivot;

    always @(posedge clk_in) begin
        if(counter >= trig) begin
            counter <= 32'b0;
            clk_pivot <= ~clk_pivot;
        end
        else
            counter <= counter + 1'b1;
    end

endmodule

module counter (
    input wire clk_in,
    input wire rst,
    input wire [3:0] S,
    input wire [3:0] N,
    input wire Enable,
    input wire direction,
    output wire [3:0] M,
    output wire Done
);

    reg [3:0] M_pivot;
    reg Done_pivot = 1'b0;

    assign Done = Done_pivot;
    assign M = M_pivot;

    always @(posedge clk_in) begin
        if (rst) begin
            M_pivot <= S;
            if (direction)
                Done_pivot <= 1'b0;
            else
                Done_pivot <= 1'b1;
        end
        else if (Enable) begin
            if (direction) begin
                if (Done_pivot == 1'b1) begin
                    M_pivot <= S;
                    Done_pivot <= 1'b0;
                end
                else begin
                    M_pivot <= M_pivot + 1'b1;
                    if (M_pivot + 1'b1 >= N || M_pivot + 1'b1 < S) begin
                        Done_pivot <= 1'b1;
                    end
                end
            end
            else begin
                if (Done_pivot == 1'b1) begin
                    M_pivot <= N;
                    Done_pivot <= 1'b0;
                end
                else begin
                    M_pivot <= M_pivot - 1'b1;
                    if (M_pivot - 1'b1 <= S || M_pivot - 1'b1 > N) begin
                        Done_pivot <= 1'b1;
                    end
                end
            end
        end
    end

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
