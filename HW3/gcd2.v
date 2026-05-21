`timescale 1ns / 1ps 

module gcd2(input clk,
            input reset, 
            input [15:0] A,
            input [15:0] B, 
            input start, 
            output reg [15:0] C,
            output reg valid);
    reg [15:0] a;
    reg [15:0] b;
    reg [1:0] state; // 0->idle, 1->processing
    always @ (posedge clk) begin
        if(reset) begin
            a <= 0;
            b <= 0;
            C <= 0;
            valid <= 0;
            state <= 0;
        end
        else begin
            valid <= 0;
            case (state)
                0: begin
                    if(start) begin
                        a <= A;
                        b <= B;
                        valid <= 0;
                        state <= 1;
                    end
                end
                1: begin
                    if(a > b) a <= a-b;
                    else if(b > a) b <= b-a;
                    else begin
                        C <= a;
                        valid <= 1;
                        state <= 0;
                    end
                end
            endcase
        end

    end


endmodule

