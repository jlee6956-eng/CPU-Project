module mux2_tb;

    reg a, b, sel;
    wire y;

    mux2 uut (.a(a), .b(b), .sel(sel), .y(y));

    initial begin
        $display("Starting MUX test");

        a = 0; b = 1; sel = 0;
        #1 $display("sel=0 y=%d", y);

        sel = 1;
        #1 $display("sel=1 y=%d", y);

        $finish;
    end

endmodule