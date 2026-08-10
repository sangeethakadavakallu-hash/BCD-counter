module bcd_counter #(
    parameter CLK_DIV = 10
)(
    input  wire       clk,
    input  wire       reset,
    output reg [6:0]  seg
);

    reg [3:0] bcd;
    reg [31:0] clk_count;

    // ---------------------------------------------------------
    // BCD Counter
    // ---------------------------------------------------------
    always @(posedge clk or posedge reset) begin

        if (reset) begin
            bcd       <= 4'd0;
            clk_count <= 0;
        end

        else begin

            if (clk_count == CLK_DIV - 1) begin

                clk_count <= 0;

                if (bcd == 4'd9)
                    bcd <= 4'd0;
                else
                    bcd <= bcd + 1'b1;

            end

            else begin
                clk_count <= clk_count + 1'b1;
            end

        end

    end

    // ---------------------------------------------------------
    // 7-Segment Decoder
    // Common-Anode Display
    // 0 = ON, 1 = OFF
    // ---------------------------------------------------------
    always @(*) begin

        case (bcd)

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