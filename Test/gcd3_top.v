`timescale 1ns / 1ps
module gcd3_top(
    input clk,
    input reset,
    input [15:0] A,
    input [15:0] B,
    input [15:0] C,
    input start,
    output reg [15:0] D,
    output reg valid
);

localparam IDLE = 0, CALC1 = 2, CALC2 = 3;
reg [2:0] state;
reg [15:0] a1, b1;  
reg [15:0] a2, b2;  

// GCD 
always @(posedge clk or posedge reset) begin
    if (reset) begin
        state <= IDLE;
        D <= 0;
        valid <= 0;
        a1 <= 0; b1 <= 0;
        a2 <= 0; b2 <= 0;
    end else begin
        valid <= 0; 
        case (state)
            IDLE: begin
                if (start) begin
                    a1 <= A;
                    b1 <= B;
                    state <= CALC1;
                end
            end
            CALC1: begin
                if (a1 > b1)
                    a1 <= a1 - b1;
                else if (b1 > a1)
                    b1 <= b1 - a1;
                else begin
                    a2 <= a1;  
                    b2 <= C;
                    state <= CALC2;
                end
            end
            CALC2: begin
                if (a2 > b2)
                    a2 <= a2 - b2;
                else if (b2 > a2)
                    b2 <= b2 - a2;
                else begin
                    D <= a2;
                    valid <= 1;
                    state <= IDLE;
                end
            end
        endcase
    end
end

endmodule
