// Signed Multiplier Module
`timescale 1ns / 1ps

module signed_multiplier #(
    parameter WIDTH = 16
)(
    input  wire signed [WIDTH-1:0] A,
    input  wire signed [WIDTH-1:0] B,

    output wire signed [2*WIDTH-1:0] P
);

    // Signed multiplication
    assign P = A * B;

endmodule
