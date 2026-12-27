module up_counter (
    input  wire       clk,
    input  wire       reset,
    output reg  [3:0] count
);

    always @(posedge clk) begin
        if (reset == 1'b1)
            count <= 4'd0;          
        else
            count <= count + 4'd1;  
    end

endmodule