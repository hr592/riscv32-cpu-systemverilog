module instruction_decoder ( //translator that produces control signals
    input logic [31:0] instruction, //RISC-V official instruction
    output logic [4:0] rs1_addr, rs2_addr, rd_addr, //register file addresses
    output logic [2:0] alu_op, //control signal designed for ALU (3 bit op)
    output logic reg_write,
    output logic valid,
    output logic alu_src_imm //control signal for ALU to select between register or immediate value
);

//internal signals
logic [6:0] funct7;
logic [2:0] funct3;
logic [6:0] opcode;

assign opcode = instruction[6:0];
assign funct3 = instruction[14:12];
assign funct7 = instruction[31:25];

assign rs1_addr = instruction[19:15];
assign rs2_addr = instruction[24:20];
assign rd_addr = instruction[11:7];

always_comb begin //responds to input changes

    // Safe defaults
    alu_op = 3'b000;
    reg_write = 1'b0;
    valid = 1'b0;
    alu_src_imm = 1'b0;

    // R-type arithmetic instructions
    if (opcode == 7'b0110011) begin

        case ({funct7, funct3})

            10'b0000000_000: begin // ADD
                alu_op = 3'b000;
                reg_write = 1'b1;
                valid = 1'b1;
            end
               
            10'b0100000_000: begin // SUB
                alu_op = 3'b001;
                reg_write = 1'b1;
                valid = 1'b1;
            end

            10'b0000000_111: begin // AND
                alu_op = 3'b010;
                reg_write = 1'b1;
                valid = 1'b1;
            end

            10'b0000000_110: begin // OR
                alu_op = 3'b011;
                reg_write = 1'b1;
                valid = 1'b1;
            end

            10'b0000000_100: begin // XOR
                alu_op = 3'b100;
                reg_write = 1'b1;
                valid = 1'b1;
            end

            default: begin
                // Unsupported encoding:
                // keep the safe default outputs
            end

        endcase
    end

    else if (opcode == 7'b0010011) begin // I-type arithmetic instructions

        if (funct3 == 3'b000) begin
        // ADDI
        alu_op = 3'b000;
        alu_src_imm = 1'b1;
        reg_write = 1'b1;
        valid = 1'b1;
        end

    end
end

endmodule
