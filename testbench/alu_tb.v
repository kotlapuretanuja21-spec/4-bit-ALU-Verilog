
`timescale 1ns/1ps

module alu_tb;

reg [3:0] A, B;
reg [1:0] sel;
wire [3:0] Y;

// Connect ALU module
alu uut (
    .A(A),
    .B(B),
    .sel(sel),
    .Y(Y)
);

initial begin

    $dumpfile("alu.vcd");
    $dumpvars(0, alu_tb);

    // Test Addition
    A = 4'b0011;
    B = 4'b0010;
    sel = 2'b00;
    #10;
    $display("Addition: A=%d B=%d Y=%d", A, B, Y);

    // Test Subtraction
    A = 4'b0101;
    B = 4'b0010;
    sel = 2'b01;
    #10;
    $display("Subtraction: A=%d B=%d Y=%d", A, B, Y);

    // Test AND
    A = 4'b1100;
    B = 4'b1010;
    sel = 2'b10;
    #10;
    $display("AND: A=%b B=%b Y=%b", A, B, Y);

    // Test OR
    A = 4'b1100;
    B = 4'b1010;
    sel = 2'b11;
    #10;
    $display("OR: A=%b B=%b Y=%b", A, B, Y);

    $finish;
end

endmodule
