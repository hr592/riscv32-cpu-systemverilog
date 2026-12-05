module tb_immediate_generator;

logic [31:0] imm_i;
logic [31:0] instruction;

immediate_generator dut (
    .instruction(instruction),
    .imm_i(imm_i)
);

initial begin
    //test 1
    instruction = 32'h00A00093; //addi x1, x0, 10

    #1;

    if (imm_i !== 32'd10) begin
        $fatal(1, "Immediate generator 10 test failed!");
    end

    $display("Immediate generator 10 test passed!");

    //test 2
    instruction = 32'hFFD00093; //addi x1, x0, -3

    #1;

    if (imm_i !== -32'd3) begin
        $fatal(1, "Immediate generator -3 test failed!");
    end

    $display("Immediate generator -3 test passed!");

    //test 3
    instruction = 32'h7FF00013; //addi x0, x0, 2047

    #1;

    if (imm_i !== 32'd2047) begin
        $fatal(1, "Immediate generator 2047 test failed!");
    end

    $display("Immediate generator 2047 test passed!");

    //test 4 
    instruction = 32'h80000013; //addi x0, x0, -2048

    #1;
    if (imm_i !== -32'd2048) begin
        $fatal(1, "Immediate generator -2048 test failed!");
    end

    $display("Immediate generator -2048 test passed!");

    $display("ALL TESTS PASSED!");
    $finish;

end

endmodule
