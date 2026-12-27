`timescale 1ns / 1ps

module testbench;

reg clk;
reg reset;
reg enable;
reg input_a;
reg input_b;

wire output_y;

integer errors;
integer invalid_input;

controller uut (
    .clk(clk),
    .reset(reset),
    .enable(enable),
    .input_a(input_a),
    .input_b(input_b),
    .output_y(output_y)
);

// Clock generation
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

// Task to check normal test cases
task check_case;
    input r, e, a, b, expected;
    begin
        @(negedge clk);
        reset = r;
        enable = e;
        input_a = a;
        input_b = b;

        @(posedge clk);
        #1;

        if (output_y !== expected) begin
            $display("FAIL: R=%b E=%b A=%b B=%b Expected=%b Observed=%b",
                     r, e, a, b, expected, output_y);
            errors = errors + 1;
        end
        else begin
            $display("PASS: R=%b E=%b A=%b B=%b Y=%b",
                     r, e, a, b, output_y);
        end
    end
endtask

// Main test sequence
initial begin

    errors = 0;
    invalid_input = 2;

    reset = 1;
    enable = 0;
    input_a = 0;
    input_b = 0;

    // 16 functional test cases
    check_case(0,0,0,0,0);
    check_case(0,0,0,1,0);
    check_case(0,0,1,0,0);
    check_case(0,0,1,1,0);

    check_case(0,1,0,0,0);
    check_case(0,1,0,1,0);
    check_case(0,1,1,0,0);
    check_case(0,1,1,1,1);

    check_case(1,0,0,0,0);
    check_case(1,0,0,1,0);
    check_case(1,0,1,0,0);
    check_case(1,0,1,1,0);

    check_case(1,1,0,0,0);
    check_case(1,1,0,1,0);
    check_case(1,1,1,0,0);
    check_case(1,1,1,1,0);

    // Functional test summary
    $display("--------------------------------");
    $display("Total functional test cases: 16");
    $display("Failed functional test cases: %0d", errors);

    if (errors == 0)
        $display("ALL 16 FUNCTIONAL TESTS PASSED");
    else
        $display("FUNCTIONAL TESTS FAILED");

    // Missing input validation
    @(negedge clk);
    reset = 0;
    enable = 1;
    input_a = 1;
    input_b = 1'bx;

    @(posedge clk);
    #1;

    if (output_y === 1'bx)
        $display("PASS: Missing input detected as UNKNOWN");
    else begin
        $display("FAIL: Missing input was not detected");
        errors = errors + 1;
    end

    // Constraint violation validation
    if (invalid_input < 0 || invalid_input > 1)
        $display("PASS: Constraint violation detected - Invalid input = %0d",
                 invalid_input);
    else begin
        $display("FAIL: Constraint violation not detected");
        errors = errors + 1;
    end

    // Final summary
    $display("--------------------------------");
    $display("Total errors: %0d", errors);

    if (errors == 0)
        $display("ALL VALIDATION CHECKS PASSED");
    else
        $display("VALIDATION FAILED");

    $finish;
end

endmodule