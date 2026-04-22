module control_unit(
    input [1:0] opcode,
    output reg write_enable,
    output reg [1:0] ALU_op
);

always @(*) begin
    write_enable = 1'b0;
    ALU_op = 2'b00;

    case (opcode)
        2'b00: begin
            write_enable = 1'b1;
            ALU_op = 2'b00;
        end
        2'b01: begin
            write_enable = 1'b1;
            ALU_op = 2'b01;
        end
        2'b10: begin
            write_enable = 1'b1;
            ALU_op = 2'b10;
        end
        2'b11: begin
            write_enable = 1'b0;
            ALU_op = 2'b00;
        end
    endcase
end

endmodule