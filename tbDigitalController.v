module tbDigitalController;
  reg reset, enable, input_a, input_b;
  wire outcome;
  integer i, total;
  reg expected_outcome;

  DigitalController dut (
      .reset  (reset),
      .enable (enable),
      .input_a(input_a),
      .input_b(input_b),
      .outcome(outcome)
  );

  initial begin
    total = 0;
    // Normal Case
    $display("NORMAL CASE");
    for (i = 0; i < 16; i = i + 1) begin
      {reset, enable, input_a, input_b} = i[3:0];
      #1;
      total = total + 1;
      expected_outcome = (i == 4'b0111);
      if (outcome !== expected_outcome) begin
        $display("FAIL case_id:T%02d: reset=%b enable=%b a=%b b=%b expected_outcome=%b outcome=%b",
                 i + 1, reset, enable, input_a, input_b, expected_outcome, outcome);
      end else
        $display(
            "PASS case_id:T%02d: reset=%b enable=%b a=%b b=%b expected_outcome=%b outcome=%b",
            i + 1,
            reset,
            enable,
            input_a,
            input_b,
            expected_outcome,
            outcome
        );
    end

    #10;

    // MISSING INPUT CASE: input_a is undriven (z)
    $display("\nMISSING INPUT CASE");
    reset = 0;
    enable = 1;
    input_a = 1'bz;
    input_b = 1'b1;
    expected_outcome = 1'bx;
    #1;
    if (outcome !== expected_outcome) begin

      $display("FAIL: reset=%b enable=%b a=%b b=%b expected_outcome=%b got=%b", reset, enable,
               input_a, input_b, expected_outcome, outcome);
    end else
      $display(
          "PASS: reset=%b enable=%b a=%b b=%b expected_outcome=%b outcome=%b",
          reset,
          enable,
          input_a,
          input_b,
          expected_outcome,
          outcome
      );


    // CONSTRAINT VIOLATION: Invalid input input_a = x
    $display("\nCONSTRAINT VIOLATION CASE");
    reset = 0;
    enable = 1;
    input_a = 1'bx;
    input_b = 1'b1;
    expected_outcome = 1'bx;
    #1;
    if (outcome !== expected_outcome) begin
      $display("FAIL: reset=%b enable=%b a=%b b=%b expected_outcome=%b got=%b", reset, enable,
               input_a, input_b, expected_outcome, outcome);
    end else
      $display(
          "PASS: reset=%b enable=%b a=%b b=%b expected_outcome=%b outcome=%b",
          reset,
          enable,
          input_a,
          input_b,
          expected_outcome,
          outcome
      );


    // RESET PRIORITY CASE (wHEN RESET=1, OUTPUT IS ALWAYS LOW)
    $display("\nRESET PRIORITY CASE");
    reset = 1;
    enable = 1;
    input_a = 1'b1;
    input_b = 1'b1;
    expected_outcome = 1'b0;
    #1;
    if (outcome !== expected_outcome) begin
      $display("FAIL: reset=%b enable=%b a=%b b=%b expected_outcome=%b got=%b", reset, enable,
               input_a, input_b, expected_outcome, outcome);
    end else
      $display(
          "PASS: reset=%b enable=%b a=%b b=%b expected_outcome=%b outcome=%b",
          reset,
          enable,
          input_a,
          input_b,
          expected_outcome,
          outcome
      );

    $display("\nDone");
    $finish;
  end

endmodule
