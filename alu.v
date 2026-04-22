module alu(
    input [3:0] a,
    input [3:0] b,
    input [1:0] op,
    output reg [3:0] answer
);

always @(*) begin
    if (op == 0) begin
        answer = a + b;
    end else if (op == 1) begin
        answer = a - b;
    end else if (op == 2) begin
        answer = a & b;
    end else begin
        answer = 0;
    end 
end

endmodule