module tb_adder4;

logic [3:0] a, b;
logic cin;

logic [3:0] sum;
logic cout;

logic [4:0] expected;

int tests = 0;

adder4 dut (
    .a(a),
    .b(b),
    .cin(cin),
    .sum(sum),
    .cout(cout)
);
initial begin
    a=4'b0011;
    b=4'b0101;
    cin=1'b0;
    #1;
    $display("Initial test: a=%b b=%b cin=%b => sum=%b cout=%b", a, b, cin, sum, cout);

    for (int ai=0; ai<16; ai++) begin
        for (int bi=0; bi<16; bi++) begin
            for (int ci=0; ci<2; ci++) begin
                a=ai[3:0];
                b=bi[3:0];
                cin=ci[0];
                #1;

                expected = {1'b0,a} + {1'b0,b} + {4'b0000,cin};

                if ({cout,sum} !== expected) begin
                    $fatal("adder test failed");
                end

                tests++;
            end
        end
    end

    if (tests != 16*16*2) begin
        $fatal(1, "not all tests were run");
    end

    $display("ALL TESTS PASS");
    $finish;

end

endmodule
