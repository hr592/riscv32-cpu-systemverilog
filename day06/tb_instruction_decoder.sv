module tb_instruction_decoder;

logic [31:0] instruction;
logic [4:0] rs1_addr, rs2_addr, rd_addr;
logic [2:0] alu_op;
logic reg_write;
logic valid;
logic alu_src_imm;

instruction_decoder dut (
    .instruction(instruction),
    .rs1_addr(rs1_addr),
    .rs2_addr(rs2_addr),
    .rd_addr(rd_addr),
    .alu_op(alu_op),
    .reg_write(reg_write),
    .valid(valid),
    .alu_src_imm(alu_src_imm)
);

initial begin
    // Test 1: ADD x3, x1, x2
        instruction = 32'h002081B3;

        #1;

        if (rs1_addr !== 5'd1 ||
            rs2_addr !== 5'd2 ||
            rd_addr !== 5'd3 ||
            alu_op !== 3'b000 ||
            reg_write !== 1'b1 ||
            valid !== 1'b1 ||
            alu_src_imm !== 1'b0) begin

            $fatal(1, "ADD decoder test failed!");
        end

        $display("ADD decoder test passed!");

    // Test 2: SUB x3, x1, x2
        instruction = 32'h402081B3; //each hexadecimal is 4 bits

        #1;

        if (rs1_addr !== 5'd1 ||
            rs2_addr !== 5'd2 ||
            rd_addr !== 5'd3 ||
            alu_op !== 3'b001 ||
            reg_write !== 1'b1 ||
            valid !== 1'b1 ||
            alu_src_imm !== 1'b0) begin

            $fatal(1, "SUB decoder test failed!");
        end

        $display("SUB decoder test passed!");
    
    // Test 3: AND x3, x1, x2
        instruction = 32'h0020F1B3;

        #1;

        if (rs1_addr !== 5'd1 ||
            rs2_addr !== 5'd2 ||
            rd_addr !== 5'd3 ||
            alu_op !== 3'b010 ||
            reg_write !== 1'b1 ||
            valid !== 1'b1 ||
            alu_src_imm !== 1'b0) begin

            $fatal(1, "AND decoder test failed!");
        end

        $display("AND decoder test passed!");

    // Test 4: OR x3, x1, x2
        instruction = 32'h0020E1B3;

        #1;

        if (rs1_addr !== 5'd1 ||
            rs2_addr !== 5'd2 ||
            rd_addr !== 5'd3 ||
            alu_op !== 3'b011 ||
            reg_write !== 1'b1 ||
            valid !== 1'b1 ||
            alu_src_imm !== 1'b0) begin

            $fatal(1, "OR decoder test failed!");
        end

        $display("OR decoder test passed!");

    // Test 5: XOR x3, x1, x2
        instruction = 32'h0020C1B3;

        #1;

        if (rs1_addr !== 5'd1 ||
            rs2_addr !== 5'd2 ||
            rd_addr !== 5'd3 ||
            alu_op !== 3'b100 ||
            reg_write !== 1'b1 ||
            valid !== 1'b1 ||
            alu_src_imm !== 1'b0) begin

            $fatal(1, "XOR decoder test failed!");
        end

        $display("XOR decoder test passed!");

    //Test 6: Unsupported funct7
        instruction = {
            7'b1111111,  // Unsupported funct7
            5'd2,
            5'd1,
            3'b000,
            5'd3,
            7'b0110011
        };

        #1;

        if (valid !== 1'b0 ||
            reg_write !== 1'b0 ||
            alu_op !== 3'b000 ||
            alu_src_imm !== 1'b0) begin
            $fatal(1, "Unsupported funct7 test failed!");
        end

        $display("Unsupported funct7 test passed!");

    //Test 7: Unsupported opcode
        instruction = {
            7'b0000000,
            5'd2,
            5'd1,
            3'b000,
            5'd3,
            7'b1111111 // Unsupported opcode
        };

        #1;

        if (valid !== 1'b0 ||
            reg_write !== 1'b0 ||
            alu_op !== 3'b000 ||
            alu_src_imm !== 1'b0) begin
            $fatal(1, "Unsupported opcode test failed!");
        end

        $display("Unsupported opcode test passed!");

    //Test 8: AADI 10
        instruction = 32'h00A00093; //addi x1, x0, 10

        #1;

        if (valid !== 1'b1 ||
            reg_write !== 1'b1 ||
            alu_op !== 3'b000 ||
            alu_src_imm !== 1'b1) begin
            $fatal(1, "ADDI decoder test failed!");
        end

        $display("ADDI decoder test passed!");

    //Test 9: AADI -3
        instruction = 32'hFFD00093; //addi x1, x0, -3

        #1;

        if (valid !== 1'b1 ||
            reg_write !== 1'b1 ||
            alu_op !== 3'b000 ||
            alu_src_imm !== 1'b1 ||
            rs1_addr !== 5'd0 ||
            rd_addr !== 5'd1) begin
            $fatal(1, "ADDI -3 decoder test failed!");
        end

        $display("ADDI -3 decoder test passed!");

    //Test 10: Unsuported I type instruction
        instruction = 32'h00A01093;

        #1;

        if (valid !== 1'b0 ||
            reg_write !== 1'b0 ||
            alu_op !== 3'b000 ||
            alu_src_imm !== 1'b0 ||
            rs1_addr !== 5'd0 ||
            rd_addr !== 5'd1) begin
            $fatal(1, "ADDI unsupported decoder test failed!");
        end

        $display("ADDI unsupported decoder test passed!");

    $display("ALL TESTS PASS!");
    $finish;

end

endmodule
