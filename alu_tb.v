module alu_tb;
    reg [3:0] a, b;
    reg [1:0] op;
    wire [3:0] answer;
    
    alu my_alu (.a(a), .b(b), .op(op), .answer(answer));

    initial begin
        $display("Staring ALU test");

        a = 4; b = 14; op = 0;
        #1 $display("op = 0, answer = %d", answer);
        $finish;
    end
endmodule