`timescale 1ns/1ps

module alu_tb;
    logic a, b, c;

    alu dut (
        .a(a),
        .b(b),
        .c(c)
    );

    initial begin
      $dumpfile("alu.fst");
      $dumpvars(0,alu_tb);

      a = 1'b0; b = 1'b0;
        #5;
        if (c !== (a & b))
            $fatal("FAIL: a=%b b=%b c=%b", a, b, c);

        a = 1'b0; b = 1'b1;
        #5;
        if (c !== (a & b))
            $fatal("FAIL: a=%b b=%b c=%b", a, b, c);

        a = 1'b1; b = 1'b0;
        #5;
        if (c !== (a & b))
            $fatal("FAIL: a=%b b=%b c=%b", a, b, c);

        a = 1'b1; b = 1'b1;
        #5;
        if (c !== (a & b))
            $fatal("FAIL: a=%b b=%b c=%b", a, b, c);

        $display("ALU TEST: PASS");
        $finish;
    end
endmodule 
