module register32 (
    input logic rst,
    input logic en,
    input logic clk,
    input logic [31:0] d,
    output logic [31:0] q
);

always_ff @(posedge clk) begin
    if (rst) begin
        q<=32'd0;
    end
    else if (en) begin //only if rst is 0 check if en is 1 to update q
        q<=d;
    end //if none of these are met then q holds its prev value
end

endmodule
