`timescale 1ns / 1ps 

module gcd3_top(input clk,
                input reset,
                input [15:0] A,
                input [15:0] B,
                input [15:0] C,
                input start,
                output [15:0] D,
                output reg valid);
    /* Implement your design here. */
    reg [15:0] a;
    reg [15:0] b;
    reg [15:0] c;

    reg [15:0] gcd = 0;

    reg [0:0] valid_ab = 0; // if first two numbers complete
    reg [0:0] start_1 = 0;

    gcd2 g0(.clk(clk), .reset(reset), .A(a), .B(b), .start(start_1), .C(gcd), .valid(valid_ab));

    gcd2 g1(.clk(clk), .reset(reset), .A(gcd), .B(c), .start(valid_ab), .C(D), .valid(valid));

    always @ (posedge clk) begin
        if(reset) begin
            a <= 0;
            b <= 0;
            c <= 0;
            gcd <= 0;
            valid_ab <= 0;
            valid <= 0;
            start_1 <= 0;
        end
        
        else begin
            valid <= 0;
            valid_ab <= 0;
            start_1 <= 0;
            if(start) begin
                a <= A;
                b <= B;
                c <= C;
                start_1 <= start;
            end
        end
        
    end

endmodule
