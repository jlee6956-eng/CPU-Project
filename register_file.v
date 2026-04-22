module register_file(
    input clk,
    input write_enable,
    input [1:0] writeReg,
    input [3:0] writeData,
    input [1:0] readA,
    input [1:0] readB,
    output [3:0] outA,
    output [3:0] outB
);

    reg [3:0] regs [0:3];

    initial begin
        regs[0] = 4'd3;
        regs[1] = 4'd5;
        regs[2] = 4'd12;
        regs[3] = 4'd10;
    end

    assign outA = regs[readA];
    assign outB = regs[readB];

    always @(posedge clk) begin
        if (write_enable)
            regs[writeReg] <= writeData;
    end

endmodule