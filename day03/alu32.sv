module alu32 (
    input logic [31:0] a, b,
    input logic [2:0] op, //3 bit operation selector
    output logic [31:0] result,
    output logic zero
);

    always_comb begin
        case (op)
            3'b000: result = a + b; //add
            3'b001: result = a - b; //sub
            3'b010: result = a & b; //and
            3'b011: result = a | b; //or
            3'b100: result = a ^ b; //xor
            default: result = 32'b0; //if none of them match output 0
        endcase
    end

    assign zero = (result == 32'b0); //if result is 0 then zero=1 else zero=0

endmodule
