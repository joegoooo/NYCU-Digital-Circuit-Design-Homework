module matrix_top(input [15:0] A, input [7:0] x, output [17:0] y);

    wire [8:0] y0;
    wire [8:0] y1;
    dot dot0(A[15:8], x[7:0], y0);
    dot dot1(A[7:0], x[7:0], y1);

    assign y = {y0, y1};

endmodule

