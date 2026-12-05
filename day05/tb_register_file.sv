module tb_register_file;

    logic clk, rst, we;
    logic [4:0] rs1_addr, rs2_addr, rd_addr;
    logic [31:0] rd_data;
    logic [31:0] rs1_data, rs2_data;

    register_file dut (
        .clk(clk),
        .rst(rst),
        .we(we),
        .rs1_addr(rs1_addr),
        .rs2_addr(rs2_addr),
        .rd_addr(rd_addr),
        .rd_data(rd_data),
        .rs1_data(rs1_data),
        .rs2_data(rs2_data)
    );

    initial begin
        
        //test 1: Reset test
        clk = 0;
        rst = 1;
        we = 0;

        rs1_addr = 5'd1;
        rs2_addr = 5'd31;
        rd_addr = 5'd0;
        rd_data = 32'd0;

        // Generate a rising clock edge
        #1;
        clk = 1;
        #1;

        // Both selected registers should contain zero
        if (rs1_data !== 32'd0 ||
            rs2_data !== 32'd0) begin
            $fatal(1, "Reset test failed!");
        end

        $display("Reset test passed!");

        //test 2
        rst = 0;
        we = 1;
        clk = 0;
        rd_addr = 5'd5;
        rd_data = 32'd42;
        rs1_addr = 5'd5;

        // Check before the rising edge
        #1;
        if (rs1_data !== 32'd0) begin
            $fatal(1, "x5 changed before clock edge!");
        end

        clk = 1;
        #1;

        if (rs1_data !== 32'd42) begin
            $fatal(1, "Write test failed!");
        end

        $display("Write test passed!");

        //test 3: simoultaneous reads
        we = 1;
        rst=0;
        clk=0;
        rd_addr = 5'd7;
        rd_data = 32'd99;
        rs1_addr = 5'd5;
        rs2_addr = 5'd7;

        //check before rising edge
        #1;

        if (rs1_data !== 32'd42 || rs2_data !== 32'd0) begin
            $fatal(1, "Simultaneous read test failed before clock edge!");
        end

        clk = 1;
        #1;

        if (rs1_data !== 32'd42 || rs2_data !== 32'd99) begin
            $fatal(1, "Simultaneous read test failed after clock edge!");
        end

        $display("Simultaneous read test passed!");

        //test 4: write when we=0
        we = 0;
        rst=0;
        clk=0;
        rd_addr = 5'd7;
        rd_data = 32'd200;
        rs2_addr = 5'd7;

        #1;
        clk=1;
        #1;

        if (rs2_data !== 32'd99) begin
            $fatal(1, "Write when we=0 test failed!");
        end

        $display("Write when we=0 test passed!");

        //test 5: write to x0
        we = 1;
        rst=0;
        clk=0;
        rd_addr = 5'd0;
        rd_data = 32'd123;
        rs1_addr = 5'd0;

        #1;
        clk=1;
        #1;

        if (rs1_data !== 32'd0) begin
            $fatal(1, "Write to x0 test failed!");
        end

        $display("Write to x0 test passed!");

        // Test 6: Reset priority
        rst = 1;
        we = 1;
        clk = 0;

        rd_addr = 5'd5;
        rd_data = 32'd200;

        rs1_addr = 5'd5;
        rs2_addr = 5'd7;

        // Check existing values before reset
        #1;

        if (rs1_data !== 32'd42 ||
            rs2_data !== 32'd99) begin
            $fatal(1, "Values incorrect before reset!");
        end

        // Generate rising clock edge
        clk = 1;
        #1;

        if (rs1_data !== 32'd0 ||
            rs2_data !== 32'd0) begin
            $fatal(1, "Reset priority test failed!");
        end

        $display("Reset priority test passed!");

        $display("ALL TESTS PASSED!");

    end

endmodule
