module datapath(
    input clk,
    input [7:0] instruction,
    output [3:0] answer
);

    // internal wires
    wire [1:0] opcode, readA, readB, writeReg;
    wire [3:0] outA, outB, alu_out;
    wire write_enable;
    wire [1:0] ALU_op;

    assign opcode   = instruction[7:6];
    assign readA    = instruction[5:4];
    assign readB    = instruction[3:2];
    assign writeReg = instruction[1:0];

    control_unit cu (
        .opcode(opcode),
        .write_enable(write_enable),
        .ALU_op(ALU_op)
    );

    register_file rf (
        .clk(clk),
        .write_enable(write_enable),
        .writeReg(writeReg),
        .writeData(alu_out),
        .readA(readA),
        .readB(readB),
        .outA(outA),
        .outB(outB)
    );

    alu my_alu (
        .a(outA),
        .b(outB),
        .op(ALU_op),
        .answer(alu_out)
    );

    assign answer = alu_out;

endmodule