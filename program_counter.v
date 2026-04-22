module program_counter (
    input clk,
    input reset,
    input [7:0] next_pc,
    output reg [7:0] pc);

always @(posedge(clk) or posedge(reset)) begin
    if (reset)
        pc <= 8'd0;
    else 
        pc <= next_pc;
end


endmodule