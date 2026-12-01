
`timescale 1ns/1ps

module tb_det1011();

    // Testbench signals
    logic tb_clk, tb_rst, tb_din, tb_found;

    // Reference model signals
    logic expected_found;
    logic [3:0] history;

    integer error_count = 0;

    // DUT instantiation
    moore_1011 dut  (
        .clk(tb_clk),
        .rst(tb_rst),
        .din(tb_din),
        .found(tb_found)
    );

    // Clock generation
    // 10ns high + 10ns low = 20ns period
    initial begin
        tb_clk = 0;
        forever #10 tb_clk = ~tb_clk;
    end

    // Directed test pattern
    localparam int N = 28;

    localparam logic [N-1:0] pattern =
        28'b1111_1011_0111_0111_0110_0000_1010;

    // Reference model
    // Tracks the last four input bits
    always @(posedge tb_clk) begin

        if (tb_rst) begin
            history = 4'b0000;
            expected_found = 1'b0;
        end

        else begin
            history = {history[2:0], tb_din};

            expected_found = (history == 4'b1011);
        end

    end

    // Self-checking mechanism
    // Wait for DUT nonblocking assignments to update
    always @(posedge tb_clk) begin

        #1ps;

        if (!tb_rst) begin

            if (tb_found !== expected_found) begin

                error_count = error_count + 1;

                $error("TEST FAILED | Time=%0t | Expected=%b | Actual=%b",
                       $time, expected_found, tb_found);

            end

            else if (expected_found) begin

                $display("TEST PASSED | 1011 DETECTED | Time=%0t",
                         $time);

            end

        end

    end

    // Stimulus generation
    initial begin

        // Initialise testbench inputs
        tb_rst = 1'b1;
        tb_din = 1'b0;

        // Hold reset for two clock cycles
        repeat (2) @(negedge tb_clk);

        tb_rst = 1'b0;

        // Send directed test pattern (MSB first)
        for (int i = 0; i < N; i++) begin

            @(negedge tb_clk);

            tb_din = pattern[N-1-i];

        end

        // Generate 1000 random input bits
        repeat (1000) begin

            @(negedge tb_clk);

            tb_din = $urandom_range(1, 0);

        end

        // Finish simulation
        @(negedge tb_clk);

        $display("--------------------------------");
        $display("SIMULATION COMPLETE");
        $display("Total errors: %0d", error_count);

        if (error_count == 0)
            $display("OVERALL RESULT: PASS");
        else
            $display("OVERALL RESULT: FAIL");

        $display("--------------------------------");

        $finish;

    end

    // Continuous monitoring
    initial begin

        $monitor("Time=%0t | CLK=%b | DIN=%b | History=%b | Expected=%b | Actual=%b",
                 $time, tb_clk, tb_din, history,
                 expected_found, tb_found);

    end

endmodule
