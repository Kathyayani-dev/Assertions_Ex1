# code for assertion example
...
  `timescale 1ns/1ps

module top;

  logic clk;
  logic in;
  logic y;

  // Clock generation
  always #5 clk = ~clk;

  // ---------------------------------
  // Sequence: 101
  // ---------------------------------
  sequence seq101;
    in ##1 !in ##1 in;
  endsequence

  // ---------------------------------
  // Property
  // If 101 occurs → y should be HIGH
  // ---------------------------------
  property p1;
    @(posedge clk)
    seq101 |-> y;
  endproperty

  // Assertion
  assert property(p1);

  // ---------------------------------
  // Stimulus
  // ---------------------------------
  initial begin

    $dumpfile("dump.vcd");
    $dumpvars(0, top);

    clk = 0;
    in  = 0;
    y   = 0;

    // PASS CASE : 101
    #10 in = 1;
    #10 in = 0;
    #10 in = 1; y = 1;

    // FAIL CASE : 101 but y=0
    #10 in = 1;
    #10 in = 0;
    #10 in = 1; y = 0;

    #30 $finish;
  end

endmodule
...                    
