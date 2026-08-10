module digital_stopwatch #(
    parameter CLK_DIV = 10
)(
    input  wire       clk,
    input  wire       reset,
    input  wire       start,
    input  wire       stop,
    output reg [6:0]  seg,
    output reg [3:0]  an
);

    reg        running;
    reg [5:0]  seconds;
    reg [31:0] clk_count;

    reg [1:0] digit_select;
    reg [3:0] digit;

    // ---------------------------------------------------------
    // START / STOP CONTROL
    // ---------------------------------------------------------
    always @(posedge clk or posedge reset) begin
        if (reset)
            running <= 1'b0;
        else if (start)
            running <= 1'b1;
        else if (stop)
            running <= 1'b0;
    end

    // ---------------------------------------------------------
    // ONE-SECOND COUNTER
    // CLK_DIV is kept small for simulation.
    // For real FPGA hardware, set it according to clock speed.
    // ---------------------------------------------------------
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            clk_count <= 0;
            seconds   <= 0;
        end
        else if (running) begin

            if (clk_count == CLK_DIV - 1) begin
                clk_count <= 0;

                if (seconds == 59)
                    seconds <= 0;
                else
                    seconds <= seconds + 1'b1;
            end
            else begin
                clk_count <= clk_count + 1'b1;
            end

        end
        else begin
            clk_count <= 0;
        end
    end

    // ---------------------------------------------------------
    // 7-SEGMENT DISPLAY MULTIPLEXING
    // ---------------------------------------------------------
    always @(posedge clk or posedge reset) begin
        if (reset)
            digit_select <= 0;
        else
            digit_select <= digit_select + 1'b1;
    end

    // Select display digit
    always @(*) begin

        case (digit_select)

            2'b00: begin
                an    = 4'b1110;
                digit = seconds % 10;
            end

            2'b01: begin
                an    = 4'b1101;
                digit = seconds / 10;
            end

            default: begin
                an    = 4'b1111;
                digit = 4'd0;
            end

        endcase

    end

    // ---------------------------------------------------------
    // 7-SEGMENT DECODER
    // Common-anode display
    // 0 = ON, 1 = OFF
    // ---------------------------------------------------------
    always @(*) begin

        case (digit)

            4'd0: seg = 7'b1000000;
            4'd1: seg = 7'b1111001;
            4'd2: seg = 7'b0100100;
            4'd3: seg = 7'b0110000;
            4'd4: seg = 7'b0011001;
            4'd5: seg = 7'b0010010;
            4'd6: seg = 7'b0000010;
            4'd7: seg = 7'b1111000;
            4'd8: seg = 7'b0000000;
            4'd9: seg = 7'b0010000;

            default:
                seg = 7'b1111111;

        endcase

    end

endmodule
