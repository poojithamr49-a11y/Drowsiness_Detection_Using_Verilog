module drowsy_fsm(
    input clk,
    input rst,
    input eye_closed,
    input timeout,
    output reg alert
);

    reg [1:0] ps, ns;

    localparam [1:0] IDLE = 2'b00,
                     COUNTING = 2'b01,
                     ALERT = 2'b10;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            ps <= IDLE;
        end else begin
            ps <= ns;
        end
    end

    always @(*) begin
        ns = ps;

        case (ps)
            IDLE: begin
                if (eye_closed)
                    ns = COUNTING;
            end

            COUNTING: begin
                if (timeout)
                    ns = ALERT;
                else if (!eye_closed)
                    ns = IDLE;
            end

            ALERT: begin
                if (!eye_closed)
                    ns = IDLE;
            end

            default: begin
                ns = IDLE;
            end
        endcase
    end

    always @(*) begin
        alert = (ps == ALERT);
    end

endmodule
