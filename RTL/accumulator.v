// Accumulator module
`timescale 1ns / 1ps

module accumulator #(
    parameter INPUT_WIDTH = 32,
    parameter ACC_WIDTH   = 32
)(
    input  wire                          clk,
    input  wire                          rst,
    input  wire                          enable,
    input  wire                          clear,
    input  wire signed [INPUT_WIDTH-1:0] data_in,
    output reg signed [ACC_WIDTH-1:0]    acc_out
);

    always @(posedge clk or posedge rst) begin

        if (rst)
            acc_out <= 0;

        else if (clear)
            acc_out <= 0;

        else if (enable)
            acc_out <= acc_out + data_in;

    end

endmodule
