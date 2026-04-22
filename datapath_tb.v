`timescale 1ns/1ps

module datapath_tb;
    reg clk;
    reg [7:0] instruction;
    wire [3:0] answer;

    datapath dut (
        .clk(clk),
        .instruction(instruction),
        .answer(answer)
    );

    always #5 clk = ~clk;

    task check_reg;
        input [1:0] regnum;
        input [3:0] expected;
        begin
            case (regnum)
                2'b00: if (dut.rf.regs[0] !== expected) begin
                    $display("FAIL: R0 expected %0d got %0d", expected, dut.rf.regs[0]);
                    $fatal;
                end
                2'b01: if (dut.rf.regs[1] !== expected) begin
                    $display("FAIL: R1 expected %0d got %0d", expected, dut.rf.regs[1]);
                    $fatal;
                end
                2'b10: if (dut.rf.regs[2] !== expected) begin
                    $display("FAIL: R2 expected %0d got %0d", expected, dut.rf.regs[2]);
                    $fatal;
                end
                2'b11: if (dut.rf.regs[3] !== expected) begin
                    $display("FAIL: R3 expected %0d got %0d", expected, dut.rf.regs[3]);
                    $fatal;
                end
            endcase
        end
    endtask

task run_instr;
    input [1:0] op;
    input [1:0] ra;
    input [1:0] rb;
    input [1:0] wr;
    input [3:0] expected_answer;
    input expected_we;
    input [1:0] expected_alu_op;
    input [3:0] expected_written_value;
    begin
        @(negedge clk);
        instruction = {op, ra, rb, wr};

        #1;

        if (dut.write_enable !== expected_we) begin
            $display("FAIL: write_enable expected %b got %b", expected_we, dut.write_enable);
            $fatal;
        end

        if (dut.ALU_op !== expected_alu_op) begin
            $display("FAIL: ALU_op expected %b got %b", expected_alu_op, dut.ALU_op);
            $fatal;
        end

        if (expected_we) begin
            if (answer !== expected_answer) begin
                $display("FAIL: answer expected %0d got %0d", expected_answer, answer);
                $fatal;
            end
        end

        @(posedge clk);
        #1;

        if (expected_we) begin
            check_reg(wr, expected_written_value);
        end
    end
endtask


    initial begin
        clk = 0;
        instruction = 8'b11000000;

        run_instr(2'b00, 2'b00, 2'b01, 2'b10, 4'd8,  1'b1, 2'b00, 4'd8);
        run_instr(2'b01, 2'b10, 2'b00, 2'b11, 4'd5,  1'b1, 2'b01, 4'd5);
        run_instr(2'b10, 2'b10, 2'b11, 2'b01, 4'd0,  1'b1, 2'b10, 4'd0);
        run_instr(2'b11, 2'b01, 2'b10, 2'b00, 4'd0,  1'b0, 2'b00, 4'd0);

        $display("All tests passed.");
        $finish;
    end
endmodule