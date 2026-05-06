module sequence_detector (
    input clk,
    input reset,
    input din,
    output reg detected
);

    reg [2:0] state, next_state;

    parameter S0 = 3'b000; // No match
    parameter S1 = 3'b001; // Detected: 1
    parameter S2 = 3'b010; // Detected: 10
    parameter S3 = 3'b011; // Detected: 101
    parameter S4 = 3'b100; // Detected: 1011

    // State register
    always @(posedge clk or posedge reset) begin
        if (reset)
            state <= S0;
        else
            state <= next_state;
    end

    // Next state logic
    always @(*) begin
        case (state)
            S0: begin
                if (din == 1'b1)
                    next_state = S1;
                else
                    next_state = S0;
            end

            S1: begin
                if (din == 1'b0)
                    next_state = S2;
                else
                    next_state = S1;
            end

            S2: begin
                if (din == 1'b1)
                    next_state = S3;
                else
                    next_state = S0;
            end

            S3: begin
                if (din == 1'b1)
                    next_state = S4;
                else
                    next_state = S2;
            end

            S4: begin
                if (din == 1'b1)
                    next_state = S1;
                else
                    next_state = S2;
            end

            default: next_state = S0;
        endcase
    end

    // Output logic
    always @(*) begin
        if (state == S4)
            detected = 1'b1;
        else
            detected = 1'b0;
    end

endmodule