module up_counter_tb;

    reg clk;
    reg reset;
    wire [3:0] count;

    up_counter dut (
        .clk   (clk),
        .reset (reset),
        .count (count)
    );

    // One clock cycle takes 10 ns.
    always #5 clk = ~clk;

    initial begin
        clk   = 0;
        reset = 1;

        $monitor("Time = %0d ns, reset = %b, count = %0d",
                 $time, reset, count);

        #20 reset = 0;   // Start counting.
        #180 reset = 1;  // Reset after the count wraps around.
        #20 reset = 0;   // Start counting again.
        #40 $finish;
    end

endmodule