// Energy Efficient MAC Module
`timescale 1ns / 1ps

module signed_mac #(
    parameter DATA_WIDTH = 16,
    parameter ACC_WIDTH  = 32
)(
    input  wire                         clk,
    input  wire                         rst,
    input  wire                         enable,
    input  wire                         clear,
    input  wire signed [DATA_WIDTH-1:0] A,
    input  wire signed [DATA_WIDTH-1:0] B,

    output wire signed [2*DATA_WIDTH-1:0] product,
    output wire signed [ACC_WIDTH-1:0]     acc_out
);

    // Multiplier output
    wire signed [2*DATA_WIDTH-1:0] mult_result;

    // Accumulator output
    wire signed [ACC_WIDTH-1:0] acc_result;

    // Signed multiplier
    signed_multiplier #(
        .WIDTH(DATA_WIDTH)
    ) u_multiplier (
        .A(A),
        .B(B),
        .P(mult_result)
    );

    // Accumulator
    accumulator #(
        .INPUT_WIDTH(2*DATA_WIDTH),
        .ACC_WIDTH(ACC_WIDTH)
    ) u_accumulator (
        .clk(clk),
        .rst(rst),
        .enable(enable),
        .clear(clear),
        .data_in(mult_result),
        .acc_out(acc_result)
    );

    assign product = mult_result;
    assign acc_out = acc_result;

endmodule
