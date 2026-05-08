module tb;
    reg clk, rst;

    risc_v_single_cycle dut (
        .clk(clk),
        .rst(rst)
    );

    // Clock 100MHz 
    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst = 1;
        #15
	rst = 0;
        #100000;
        $finish;
    end

   endmodule
