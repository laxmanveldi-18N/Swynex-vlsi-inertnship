// Code your testbench here
// or browse Examples

 
module testbench;

reg reset, enable, input_a, input_b;
wire output_y;

integer r, e, a, b;

digital_controller dut (
    .reset(reset),
    .enable(enable),
    .input_a(input_a),
    .input_b(input_b),
    .output_y(output_y)
);

initial begin

    $display("R E A B | Expected Observed");

    for (r = 0; r <= 1; r = r + 1)
    for (e = 0; e <= 1; e = e + 1)
    for (a = 0; a <= 1; a = a + 1)
    for (b = 0; b <= 1; b = b + 1) begin

        reset = r;
        enable = e;
        input_a = a;
        input_b = b;

        #10;

        if (r == 0 && e == 1 && a == 1 && b == 1)
            $display("%b %b %b %b | 1        %b",
            reset, enable, input_a, input_b, output_y);
        else
            $display("%b %b %b %b | 0        %b",
            reset, enable, input_a, input_b, output_y);

    end
// Test 17: Missing Input
reset = 0;
enable = 1;
input_a = 1'bx;
input_b = 1;
#10;
$display("Missing Input | Expected: X | Observed: %b", output_y);

// Test 18: Invalid Reset Control
reset = 1'bx;
enable = 1;
input_a = 1;
input_b = 1;
#10;
$display("Constraint Violation | Expected: X | Observed: %b", output_y);
    $finish;

end

endmodule

  
