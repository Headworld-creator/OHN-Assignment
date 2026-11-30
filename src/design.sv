module traffic_light_model #(parameter CLK_FREQUENCY=50_000_000)(
    input clk, reset,
    output reg GrA, YrA, RrA, GrB, YrB, RrB
);

    localparam S0 = 2'b00;
    localparam S1 = 2'b01;
    localparam S2 = 2'b10;
    localparam S3 = 2'b11;

    reg [1:0] current_state;
    reg [1:0] next_state;

    localparam GREEN_AND_RED = CLK_FREQUENCY * 10;
    localparam YELLO_AND_RED = CLK_FREQUENCY * 3;

    reg [31:0] counter;
    wire timer_done;

    assign timer_done = (((current_state==S0)||(current_state==S2)) && counter >= GREEN_AND_RED - 1) ||
                        (((current_state==S1)||(current_state==S3)) && counter >= YELLO_AND_RED - 1);

    always @(posedge clk) begin
        if (reset)
            counter <= 0;
        else if (timer_done)
            counter <= 0;
        else
            counter <= counter + 1;
    end
    
    always @(*) begin
        next_state = current_state;
        if (timer_done) begin
            case (current_state)
                S0: next_state = S1;
                S1: next_state = S2;
                S2: next_state = S3;
                S3: next_state = S0;
                default: next_state = S0;
            endcase
        end
    end
    
    always @(posedge clk) begin
        if (reset)
            current_state <= S0;
        else
            current_state <= next_state;
    end
    
    always @(*) begin
        GrA=0; YrA=0; RrA=0;
        GrB=0; YrB=0; RrB=0;

        case (current_state)
            S0: begin GrA=1; RrB=1; end
            S1: begin YrA=1; RrB=1; end
            S2: begin RrA=1; GrB=1; end
            S3: begin RrA=1; YrB=1; end
            default: begin RrA=1; RrB=1; end
        endcase
    end
    
endmodule


