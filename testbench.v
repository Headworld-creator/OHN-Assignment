`timescale 1ns/1ps

module traffic_light_tb;
    reg  clk = 0, reset = 0;
    wire GrA, YrA, RrA, GrB, YrB, RrB;
    
    always #5 clk = ~clk;

    traffic_light_model #(.CLK_FREQUENCY(10)) dut (
        .clk(clk),
        .reset(reset),
        .GrA(GrA), .YrA(YrA), .RrA(RrA),
        .GrB(GrB), .YrB(YrB), .RrB(RrB)
    );

    initial begin
        reset = 1;
        #10 reset = 0;

        $monitor("Time=%t | A: RrA=%b YrA=%b GrA=%b | B: RrB=%b YrB=%b GrB=%b", 
                 $time, RrA, YrA, GrA, RrB, YrB, GrB);
        #2600;
        $finish;
    end

endmodule
