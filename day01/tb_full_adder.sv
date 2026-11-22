module tb_full_adder;

    logic a, b, cin;
    logic sum, cout;
    logic [1:0] expected;

    full_adder dut (
        .a(a),
        .b(b),
        .cin(cin),
        .sum(sum),
        .cout(cout)
    );

    initial begin
        for (int i = 0; i < 8; i++) begin
            {cin, b, a} = i[2:0];

            #1;

            expected = a + b + cin;

            if ({cout, sum} !== expected)
                $fatal(1, "Full adder test failed!");

            $display(
                "a=%b b=%b cin=%b sum=%b cout=%b",
                a, b, cin, sum, cout
            );
        end

        $display("ALL TESTS PASSED!");
        $finish;
    end
endmodule
