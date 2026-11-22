module tb_register32;

    logic clk, rst, en;
    logic [31:0] d, q;

    register32 dut (
        .clk(clk),
        .rst(rst),
        .en(en),
        .d(d),
        .q(q)
    );

    initial begin

        //test 1: reset test
        clk=0;
        rst=1;
        en=0;
        d=32'd100;
        #1;

        clk=1;
        #1;

        if (q !== 32'd0) begin
            $fatal(1, "Reset test failed");
        end

        $display("Reset test passed");

        //test 2
        rst = 0;
        en = 1;
        d = 32'd42;
        clk=0;
        #1;
        clk=1;
        #1;

        if (q!==32'd42) begin
            $fatal(1, "Enable test failed");
        end

        $display("Enable test passed");

        //test 3
        rst=0;
        en=0;
        d=32'd100;
        clk=0;
        #1;
        clk=1;
        #1;

        if (q!==32'd42) begin
            $fatal(1, "Hold test failed");
        end

        $display("Hold test passed");

        //test 4
        rst=1;
        en=1;
        d=32'd99;
        clk=0;
        #1;
        clk=1;
        #1;

        if(q!==32'd0) begin
            $fatal(1, "Reset with enable test failed");
        end

        $display("Reset with enable test passed");

        $finish;

    end

endmodule
