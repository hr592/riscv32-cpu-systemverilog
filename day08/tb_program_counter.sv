module tb_program_counter;

logic clk, rst;
logic [31:0] next_pc;
logic [31:0] pc;

program_counter dut (
    .clk(clk),
    .rst(rst),
    .next_pc(next_pc),
    .pc(pc)
);

initial begin

    //test 1: reset test
    clk = 0;
    rst = 1;
    next_pc = 32'd100;

    #1;
    clk = 1;
    #1;
    
    if (pc !== 32'd0) begin
        $fatal(1, "Reset test failed!");
    end

    $display("Reset test passed!");

    //test 2: normal update
    clk = 0;
    rst = 0;
    next_pc = 32'd4;

    #1;
    clk = 1;
    #1;
    if (pc!== 32'd4) begin
        $fatal(1, "Normal update test failed!");
    end

    $display("Normal update test passed!");

    //test 3: no rising edge
    clk = 0;
    rst = 0;
    next_pc = 32'd8;

    #1;
    if (pc !== 32'd4) begin
        $fatal(1, "No rising edge test failed!");
    end
    
    $display("No rising edge test passed!");

    //test 4: another update
    clk = 1;

    #1;
    if (pc !== 32'd8) begin
        $fatal(1, "Another update test failed!");
    end

    $display("Another update test passed!");

    //test 5: jump
    clk = 0;
    rst = 0;
    next_pc = 32'd100;

    #1;
    clk = 1;
    #1;

    if (pc !== 32'd100) begin
        $fatal(1, "Jump test failed!");
    end

    $display("Jump test passed!");

    //test 6: reset priority
    clk = 0;
    rst = 1;
    next_pc = 32'd200;

    #1;
    clk = 1;
    #1;

    if (pc !== 32'd0) begin
        $fatal(1, "Reset priority test failed!");
    end

    $display("Reset priority test passed!");

    $display("All tests passed!");
    $finish;
end

endmodule
