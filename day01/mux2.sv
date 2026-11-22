module mux2 ( //defines hardware component
    input logic a, //input logic is a singal entering the circuit
    input logic b,
    input logic sel,
    output logic y //output logic is a signal leaving the circuit
);

always_comb begin //output depends on these inputs
    if (sel) //selects which signal reaches output
        y = b;
    else
        y = a;
end

endmodule
