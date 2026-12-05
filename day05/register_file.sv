module register_file (
    input logic clk, rst, we, //write enable
    input logic [4:0] rs1_addr, rs2_addr, rd_addr,
    input logic [31:0] rd_data,
    output logic [31:0] rs1_data, rs2_data
);

logic [31:0] regs [0:31];
assign rs1_data = (rs1_addr == 5'd0) ? 32'd0 : regs[rs1_addr];
assign rs2_data = (rs2_addr == 5'd0) ? 32'd0 : regs[rs2_addr];


always_ff @(posedge clk) begin

    if (rst) begin //at a rising clock edge if rst is 1 then all regiters get reset on the same clock edge
        for(int i=0; i<32; i++) begin
            regs[i] <= 32'd0;
        end
    end

    else if (we && rd_addr != 5'd0) begin //check that we is 1 and address is not x0
        regs[rd_addr] <= rd_data;
    end

end


endmodule
