`timescale 1ns / 1ps

module tb_counter;

  reg clk = 0;
  wire [3:0] count;

  counter uut (
      .clk  (clk),
      .count(count)
  );

  always #5 clk = ~clk;

  initial begin
    $dumpfile("counter.vcd");
    $dumpvars(0, tb_counter);

    #200;
    $finish;
  end

endmodule
