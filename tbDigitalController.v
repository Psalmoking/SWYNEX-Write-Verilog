module tbDigitalController;
  reg reset, enable, input_a, input_b;
  wire outcome;
  integer i, errors;
  reg expected_outcome;

  DigitalController dut (
      .reset  (reset),
      .enable (enable),
      .input_a(input_a),
      .input_b(input_b),
      .outcome(outcome)
  );

  initial begin
    errors = 0;
    // Normal Case
    for (i = 0; i < 16; i = i + 1) begin
      {reset, enable, input_a, input_b} = i[3:0];
      #1;
      expected_outcome = (i == 4'b0111);
      if (outcome !== expected_outcome) begin
        errors = errors + 1;
        $display("FAIL case_id:T%02d: reset=%b enable=%b a=%b b=%b expected_outcome=%b got=%b",
                 i + 1, reset, enable, input_a, input_b, expected_outcome, outcome);
      end else
        $display(
            "PASS case_id:T%02d: reset=%b enable=%b a=%b b=%b -> %b",
            i + 1,
            reset,
            enable,
            input_a,
            input_b,
            outcome
        );
    end

    $display("Done: %0d errors", errors);
    $finish;
  end

endmodule
