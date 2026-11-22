module tb_alu32;

logic [31:0] a;
logic [31:0] b;
logic [2:0] op;

logic [31:0] result;
logic zero;

alu32 dut (
    .a(a),
    .b(b),
    .op(op),
    .result(result),
    .zero(zero)
);

task automatic check_alu32 (
    input logic [31:0] test_a,
    input logic [31:0] test_b,
    input logic [2:0] test_op,
);

    logic [31:0] expected_result; //these are local because they are not passed in they are calculated within the task
    logic expected_zero;

    begin 
        a=test_a;
        b=test_b;
        op=test_op;

        #1;

        case (test_op) //expected result is calculated based on the operation
            3'b000: expected_result = test_a + test_b; //add
            3'b001: expected_result = test_a - test_b; //sub
            3'b010: expected_result = test_a & test_b; //and
            3'b011: expected_result = test_a | test_b; //or
            3'b100: expected_result = test_a ^ test_b; //xor
            default: expected_result = 32'b0; //if none of them match output 0
        endcase

        expected_zero = (expected_result == 32'b0); //expected zero is calculated

        if (result !== expected_result || zero !== expected_zero) begin //compare to actual alu outputs for result and zero
            $fatal("ALU verification failed");
        end
    end

endtask

initial begin

    logic [2:0] random_op;

    // Test 1: Addition
    a = 32'd5; // d is for decimal
    b = 32'd3;
    op = 3'b000;

    #1; //time to update outputs

    check_alu32(32'd5, 32'd3, 3'b000);

    if (result !== 32'd8 || zero !== 1'b0) begin // | is the bitwise or and || is logical or
        $fatal(1, "ADD test failed!");
    end

    $display("ADD test passed!");

    // Test 2: Subtraction
    a = 32'd9;
    b = 32'd9;
    op = 3'b001;

    #1;

    if (result !== 32'd0 || zero !== 1'b1) begin
        $fatal(1, "SUB test failed!");
    end

    $display("SUB test passed!");

    // Test 3: Bitwise AND
    a = 32'd5;
    b = 32'd3;
    op = 3'b010;

    #1;

    if (result !== 32'd1 || zero !== 1'b0) begin
        $fatal(1, "AND test failed!");
    end

    $display("AND test passed!");

    // Test 4: Bitwise OR
    a = 32'd5;
    b = 32'd3;
    op = 3'b011;

    #1;

    if (result !== 32'd7 || zero !== 1'b0) begin
        $fatal(1, "OR test failed!");
    end

    $display("OR test passed!");

    // Test 5: Bitwise XOR
    a = 32'd5;
    b = 32'd5;
    op = 3'b100;

    #1;

    if (result !== 32'd0 || zero !== 1'b1) begin
        $fatal(1, "XOR test failed!");
    end

    $display("XOR test passed!");


    // Boundary test: 32-bit addition wraparound
    a = 32'hFFFFFFFF;
    b = 32'd1;
    op = 3'b000;

    #1;

    if (result !== 32'h00000000 || zero !== 1'b1) begin
        $fatal(1, "Addition wraparound test failed!");
    end

    $display("Addition wraparound test passed!");

    // Boundary test: subtract from 0
    a=32'd0;
    b=32'd1;
    op=3'b001;

    #1;

    if (result !=32'hFFFFFFFF || zero != 1'b0) begin
        $fatal(1, "Subtraction boundary test failed!");
    end

    $display("Subtraction boundary test passed!");

    // Boundary test: AND with 0
    a=32'd0;
    b=32'd0;
    op=3'b010;

    #1;

    if (result != 32'd0 || zero != 1'b1) begin
        $fatal(1, "AND with 0 test failed!");
    end

    $display("AND with 0 test passed!");


    // Randomized testing
    for (int i=0; i<1000; i++) begin
        random_op = 3'($urandom_range(4, 0));

        check_alu32($urandom(), $urandom(), random_op[2:0]);
    end

    $display("1000 randomized ALU tests passed!");

    // Verify unsupported ALU operation codes
    check_alu32(32'd5, 32'd3, 3'b101);
    check_alu32(32'd5, 32'd3, 3'b110);
    check_alu32(32'd5, 32'd3, 3'b111);

    $display("Invalid operation tests passed!");
    
    $finish;

end


endmodule
