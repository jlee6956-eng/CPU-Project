module cpu (
    input clk,
    input reset,
    output [7:0] instruction,
    output [7:0] pc,
    output [3:0] answer
);

wire [7:0] next_pc;

program_counter pc_reg (
    .clk(clk),
    .reset(reset),
    .next_pc(next_pc),
    .pc(pc)
);

// Instruction Memory
instruction_memory imem (
    .pc(pc),
    .instruction(instruction)
);

// Datapath
datapath dp (
    .clk(clk),
    .instruction(instruction),
    .answer(answer)
);

// PC increment
assign next_pc = pc + 1;

endmodule