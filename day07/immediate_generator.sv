module immediate_generator (
    input logic [31:0] instruction,
    output logic [31:0] imm_i
);

assign imm_i = {{20{instruction[31]}}, instruction[31:20]}; //repeat sign bit 20 times

endmodule
