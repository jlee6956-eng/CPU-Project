`timescale 1ns/1ps

module cpu_tb;

    reg clk;
    reg reset;
    wire [7:0] instruction;
    wire [7:0] pc;
    wire [3:0] answer;

    cpu dut (
        .clk(clk),
        .reset(reset),
        .instruction(instruction),
        .pc(pc),
        .answer(answer)
    );

    // clock: 10ns period
    always #5 clk = ~clk;

    initial begin
        $dumpfile("cpu.vcd");
        $dumpvars(0, cpu_tb);

        clk = 0;
        reset = 1;

        #12;
        reset = 0;

        #100;
        $finish;
    end

    always @(posedge clk) begin
        $display("time=%0t pc=%0d instruction=%b answer=%0d",
                 $time, pc, instruction, answer);
    end

endmodule