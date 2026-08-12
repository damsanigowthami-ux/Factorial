`timescale 1ns/1ps

module factorial_tb;

    reg clk;
    reg reset;
    reg start;
    reg [3:0] n;

    wire [31:0] result;
    wire done;

    factorial uut (
        .clk(clk),
        .reset(reset),
        .start(start),
        .n(n),
        .result(result),
        .done(done)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 1;
        start = 0;
        n = 0;

        #10;
        reset = 0;

        // Test 5! = 120
        n = 5;
        start = 1;
        #10;
        start = 0;

        wait(done);
        #5;

        $display("Input = %d, Factorial = %d", n, result);

        // Test 4! = 24
        #10;
        n = 4;
        start = 1;
        #10;
        start = 0;

        wait(done);
        #5;

        $display("Input = %d, Factorial = %d", n, result);

        #20;
        $finish;
    end

endmodule
