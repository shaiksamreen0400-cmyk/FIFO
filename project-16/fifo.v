module fifo(
    input CLK,
    input RESET,
    input WRITE_EN,
    input READ_EN,
    input [7:0] DATA_IN,
    output reg [7:0] DATA_OUT,
    output FULL,
    output EMPTY
);

reg [7:0] memory [0:3];

reg [2:0] count;
reg [1:0] write_ptr;
reg [1:0] read_ptr;

assign FULL  = (count == 4);
assign EMPTY = (count == 0);

always @(posedge CLK or posedge RESET)
begin
    if (RESET)
    begin
        write_ptr <= 0;
        read_ptr <= 0;
        count <= 0;
        DATA_OUT <= 0;
    end
    else
    begin

        if (WRITE_EN && !FULL)
        begin
            memory[write_ptr] <= DATA_IN;
            write_ptr <= write_ptr + 1;
            count <= count + 1;
        end

        if (READ_EN && !EMPTY)
        begin
            DATA_OUT <= memory[read_ptr];
            read_ptr <= read_ptr + 1;
            count <= count - 1;
        end

    end
end

endmodule
