module dot(input [7:0] A, input [7:0] x, output [8:0] y);

    assign y = A[7:4] * x[7:4] + A[3:0] * x[3:0];
    
endmodule

