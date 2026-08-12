module factorial (
    input        clk,
    input        reset,
    input        start,
    input  [3:0] n,
    output reg [31:0] result,
    output reg   done
);

    reg [3:0] count;
    reg [31:0] temp;
    reg busy;

    always @(posedge clk) begin
        if (reset) begin
            result <= 32'd0;
            count  <= 4'd0;
            temp   <= 32'd1;
            done   <= 1'b0;
            busy   <= 1'b0;
        end
        else begin
            done <= 1'b0;

            if (start && !busy) begin
                if (n == 0) begin
                    result <= 32'd1;
                    done   <= 1'b1;
                end
                else begin
                    count <= 4'd1;
                    temp  <= 32'd1;
                    busy  <= 1'b1;
                end
            end
            else if (busy) begin
                if (count <= n) begin
                    temp <= temp * count;
                    count <= count + 1'b1;
                end
                else begin
                    result <= temp;
                    done   <= 1'b1;
                    busy   <= 1'b0;
                end
            end
        end
    end

endmodule
