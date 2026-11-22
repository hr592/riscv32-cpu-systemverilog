module tb_mux2;

    logic a, b, sel;
    logic y;

    mux2 dut (
        .a(a),
        .b(b),
        .sel(sel),
        .y(y)
    );

    initial begin
        for (int i = 0; i < 8; i++) begin
            {sel, b, a} = i[2:0];

            #1;

            if (y !== (sel ? b : a))
                $fatal(1, "MUX test failed!");

            $display(
                "sel=%b a=%b b=%b y=%b",
                sel, a, b, y
            );
        end

        $display("ALL TESTS PASSED!");
        $finish;
    end

endmodule
