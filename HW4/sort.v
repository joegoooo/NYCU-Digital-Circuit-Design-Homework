
module sort
#(parameter DATA_WIDTH = 8, ADDR_WIDTH = 4)
(   
    input clk,
    input reset,
    input start,
    output done,
    output en,
    output we,
    output [ADDR_WIDTH-1 : 0] addr,
    input [DATA_WIDTH-1 : 0] data_i,
    output [DATA_WIDTH-1 : 0] data_o
);


    localparam SIZE = 2 ** ADDR_WIDTH;
    localparam IDLE = 0;
    localparam READ = 1;
    localparam SORT = 2;
    localparam WRITE = 3;


    reg [DATA_WIDTH-1 : 0] data [SIZE-1 : 0];
    reg [1:0] state;
    reg [1:0] pre_state;
    reg [ADDR_WIDTH-1 : 0] count;
    reg wait_a_clk = 0;
    reg [DATA_WIDTH-1 : 0] tmp [SIZE];
    integer i, j;

    assign done = (state == IDLE && pre_state == WRITE);
    assign we = (state == WRITE);
    assign en = (state == WRITE);
    assign data_o = data[count];
    assign addr = count;

    
    always @ (posedge clk) begin
        if(reset) begin
            pre_state <= IDLE;
            state <= IDLE;
            for(i = 0; i < SIZE; i+=1) begin
                data[i] <= 0;
                tmp[i] <= 0;
            end
            count <= 0;
            wait_a_clk <= 0;
        end
        else begin
            case (state)
                IDLE: begin
                    if(start) begin
                        state <= READ;
                        pre_state <= IDLE;
                        count <= 0;
                    end
                end
                READ: begin
                    data[count] <= data_i;
                    count <= count+1;
                    if(count == SIZE-1) begin
                        wait_a_clk <= 1;
                    end
                    else if(wait_a_clk) begin
                        state <= SORT;
                        pre_state <= READ;
                        count <= 0;
                        wait_a_clk <= 0;
                    end
                end
                SORT: begin
                    for(i = 0; i < SIZE; i+=1) begin
                        data[i] <= tmp[i];
                    end
                    state <= WRITE;
                    pre_state <= SORT;
                    count <= 0;
                end
                WRITE: begin
                    count <= count+1;
                    if(count == SIZE-1) begin
                        state <= IDLE;
                        pre_state <= WRITE;
                        count <= 0;
                    end
                end

            endcase
        end
    end

    always@ (*) begin
        // store input in a reg
            for(i = 0; i < SIZE; i+=1) begin
                tmp[SIZE-1-i] = data[i];
            end
            
            // sort the reg
            for(i = 0; i < SIZE; i+=1) begin
                for(j = 1; j < SIZE-i; j+=1) begin
                    {tmp[j-1], tmp[j]} = tmp[j-1] > tmp[j] ? {tmp[j-1], tmp[j]} : {tmp[j], tmp[j-1]};
                end
            end
    end



endmodule
