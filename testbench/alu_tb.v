

`timescale 1ns/1ps

module alu_tb;

reg [3:0] A, B;
reg [1:0] sel;
wire [3:0] Y;

integer pass_count = 0;
integer fail_count = 0;

alu uut (
    .A(A),
    .B(B),
    .sel(sel),
    .Y(Y)
);

task check_result;
    input [3:0] expected;
    input [127:0] test_name;
    begin
        #1;
        if (Y === expected) begin
            $display("PASS: %s", test_name);
            pass_count = pass_count + 1;
        end
        else begin
            $display("FAIL: %s | Expected=%b Actual=%b",
                     test_name, expected, Y);
            fail_count = fail_count + 1;
        end
    end
endtask

initial begin
    $dumpfile("alu.vcd");
    $dumpvars(0, alu_tb);

    // Addition
    A = 3; B = 2; sel = 2'b00;
    check_result(5, "Addition");

    // Subtraction
    A = 5; B = 2; sel = 2'b01;
    check_result(3, "Subtraction");

    // AND
    A = 12; B = 10; sel = 2'b10;
    check_result(8, "AND");

    // OR
    A = 12; B = 10; sel = 2'b11;
    check_result(14, "OR");

    $display("----------------------");
    $display("Total PASS = %0d", pass_count);
    $display("Total FAIL = %0d", fail_count);
    $display("----------------------");

    $finish;
end

endmodule
