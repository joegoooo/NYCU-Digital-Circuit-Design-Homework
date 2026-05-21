
module mem_sort_tb;

    // Parameters
    parameter DATA_WIDTH = 8;
    parameter ADDR_WIDTH = 4;

    // Clock and reset
    reg clk;
    reg reset;
    reg start;

    // SRAM interface
    wire en, we;
    wire [ADDR_WIDTH-1:0] addr;
    wire [DATA_WIDTH-1:0] data_o;
    wire [DATA_WIDTH-1:0] data_i;
    wire done;
    wire correct;

    // Clock generation
    always #5 clk = ~clk;

    // Instantiate DUT
    sort #(DATA_WIDTH, ADDR_WIDTH) u_sort (
        .clk(clk),
        .reset(reset),
        .start(start),
        .done(done),
        .en(en),
        .we(we),
        .addr(addr),
        .data_i(data_i),
        .data_o(data_o)
    );

    // Instantiate SRAM
    sram #(DATA_WIDTH, ADDR_WIDTH) u_sram (
        .clk(clk),
        .en(en),
        .we(we),
        .addr(addr),
        .data_i(data_o),
        .data_o(data_i),
        .correct(correct)
    );

    initial begin
        $dumpfile("waveform.vcd"); // Set the name of the dump file.
        $dumpvars; // Save all signals to the dump file.
        // Initialize
        clk = 0;
        reset = 1;
        start = 0;

        // Wait and release reset
        #20;
        reset = 0;

        // Wait some cycles, then trigger start
        #20;
        start = 1;
        #10;
        start = 0;

        // Wait until sorting is done
        wait(done == 1);

        // Check correctness
        #10;
        if (correct)
            $display("Sorting correct.");
        else
            $display("Sorting error.");

        $finish;
    end

endmodule
