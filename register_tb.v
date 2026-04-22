module register_tb;
    reg clk;
    reg [3:0] d;
    wire [3:0] q;

    register uut(.clk(clk), .d(d), .q(q));

    initial begin
        $display("Starting Register Test");

        clk = 0;
        d = 5;
        #1 $display("Before clock: d=%d q=%d", d, q);

        clk = 1;
        #1 $display("After 1st tick: d=%d q=%d", d, q);

        clk = 0;

        d = 9;
        #1 $display("Changed d (no clock): d=%d q=%d", d, q);

        clk = 1;
        #1 $display("After 2nd tick: d=%d q=%d", d, q);

        $finish;
    end
endmodule