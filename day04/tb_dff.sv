module tb_dff;
    logic d;
    logic clk;
    logic q;

    dff dut (
        .d(d), 
        .clk(clk), 
        .q(q)
    );

    initial begin
        clk=0;
        d=0;

        //d capture 0 test
        #1;

        clk=1;
        #1;
        if (q !== 1'b0) begin
            $fatal(1, "Failed to capture 0");
        end

        //change d without a clock edge test
        d=1;
        #1

        if (q !==1'b0) begin
            $fatal (1, "Q changed without rising edge");
        end

        //creat a new rising edge
        clk=0;
        #1;
        clk=1;
        #1

        if (q!==1'b1) begin
            $fatal(1, "Failed to capture 1");
        end

        //my own test
        d=0;
        #1;

        if (q !== 1'b1) begin
            $fatal(1,"Q changed without rising edge");
        end

        $display("ALL TESTS PASS");
        $finish;
    end
endmodule
