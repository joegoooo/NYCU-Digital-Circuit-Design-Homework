`timescale 1ns / 1ps 
 
module gcd_tb; 
     
    // Inputs 
    reg clk; 
    reg reset; 
    reg start; 
    reg [15:0] A, B, C; 
 
    // Outputs 
    wire [15:0] D; 
    wire valid; 
 
    // Instantiate the Unit Under Test (UUT) 
    gcd3_top uut ( 
        .clk(clk), 
        .reset(reset), 
        .A(A), 
        .B(B), 
        .C(C), 
        .start(start), 
        .D(D), 
        .valid(valid) 
    ); 
    // Clock generation: 10ns period 
    always #5 clk = ~clk; 
 
    // Simulation 
    initial begin 
        $dumpfile("gcd3_tb.vcd"); 
        $dumpvars(1, uut); 
        $dumpvars(0,gcd3_tb); 
        // 初始值設定 
        clk = 0; 
        reset = 1; 
        start = 0; 
        A = 0; 
        B = 0; 
        C = 0; 
 
        // 保持 reset 一段時間 
        #20; 
        reset = 0; 
 
         // 測試案例 1: GCD(48, 64, 16) = 16 
        A = 16'd48; 
        B = 16'd64; 
        C = 16'd16; 
 
        #10 start = 1; 
        #10 start = 0; 
 
        // 等待 valid 拉高 
        wait(valid == 1); 
        $display("Test1: GCD(48,64,16) = %d (Expected 16)", D); 
 
        #10; 
 
        // 測試案例 2: GCD(21, 35, 14) = 7 
        A = 16'd21; 
        B = 16'd35; 
        C = 16'd14; 
 
        #10 start = 1; 
        #10 start = 0; 
 
        wait(valid == 1); 
        $display("Test2: GCD(21,35,14) = %d (Expected 7)", D); 
 
        #10; 
 
        // 測試案例 3: GCD(101, 103, 107) = 1 
        A = 16'd101; 
        B = 16'd103; 
        C = 16'd107; 
 
        #10 start = 1; 
        #10 start = 0; 
 
        wait(valid == 1); 
        $display("Test3: GCD(101,103,107) = %d (Expected 1)", D); 
 
        #10; 
        $finish; 
    end 
 
endmodule
