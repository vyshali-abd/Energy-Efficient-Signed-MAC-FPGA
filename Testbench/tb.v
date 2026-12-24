`timescale 1ns / 1ps

module tb_signed_mac;

    parameter DATA_WIDTH = 16;
    parameter ACC_WIDTH  = 32;

    reg clk;
    reg rst;
    reg enable;
    reg clear;

    reg signed [DATA_WIDTH-1:0] A;
    reg signed [DATA_WIDTH-1:0] B;

    wire signed [2*DATA_WIDTH-1:0] product;
    wire signed [ACC_WIDTH-1:0] acc_out;

    // DUT
    signed_mac #(
        .DATA_WIDTH(DATA_WIDTH),
        .ACC_WIDTH(ACC_WIDTH)
    ) dut (
        .clk(clk),
        .rst(rst),
        .enable(enable),
        .clear(clear),
        .A(A),
        .B(B),
        .product(product),
        .acc_out(acc_out)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin

        clk    = 0;
        rst    = 1;
        enable = 0;
        clear  = 0;
        A      = 0;
        B      = 0;

        // Reset
        #10;
        rst = 0;

        // 5 × 4 = 20
        A = 16'sd5;
        B = 16'sd4;
        enable = 1;

        #10;

        // 10 × 3 = 30
        // ACC = 20 + 30 = 50
        A = 16'sd10;
        B = 16'sd3;

        #10;

        // -5 × 4 = -20
        // ACC = 50 - 20 = 30
        A = -16'sd5;
        B = 16'sd4;

        #10;

        // 7 × -2 = -14
        // ACC = 30 - 14 = 16
        A = 16'sd7;
        B = -16'sd2;

        #10;

        // Clear accumulator
        clear = 1;
        #10;

        clear = 0;

        // 6 × 5 = 30
        A = 16'sd6;
        B = 16'sd5;

        #10;

        enable = 0;

        #20;

        $finish;

    end

endmodule
