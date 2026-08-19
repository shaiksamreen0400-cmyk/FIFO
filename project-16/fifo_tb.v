module fifo_tb;

reg CLK;
reg RESET;
reg WRITE_EN;
reg READ_EN;
reg [7:0] DATA_IN;

wire [7:0] DATA_OUT;
wire FULL;
wire EMPTY;

fifo uut(
    .CLK(CLK),
    .RESET(RESET),
    .WRITE_EN(WRITE_EN),
    .READ_EN(READ_EN),
    .DATA_IN(DATA_IN),
    .DATA_OUT(DATA_OUT),
    .FULL(FULL),
    .EMPTY(EMPTY)
);

initial begin
    CLK = 0;
    forever #5 CLK = ~CLK;
end

initial begin

    RESET = 1;
    WRITE_EN = 0;
    READ_EN = 0;
    DATA_IN = 0;

    #10;

    RESET = 0;

    // Write 10
    WRITE_EN = 1;
    DATA_IN = 8'd10;
    #10;

    // Write 20
    DATA_IN = 8'd20;
    #10;

    // Stop writing
    WRITE_EN = 0;

    // Read first data
    READ_EN = 1;
    #10;

    // Read second data
    #10;

    READ_EN = 0;

    #10;

    $finish;

end

endmodule
