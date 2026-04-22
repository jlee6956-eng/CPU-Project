module instruction_memory(
    input [7:0] pc,
    output wire [7:0] instruction
);

reg [7:0] mem [0:255];

initial begin
    mem[0] = 8'b00000110;
    mem[1] = 8'b01001011;
    mem[2] = 8'b10011001;
    mem[3] = 8'b11000000;
end

assign instruction = mem[pc];

endmodule