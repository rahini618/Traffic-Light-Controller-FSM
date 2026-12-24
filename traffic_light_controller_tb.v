`timescale 1ns / 1ps

module traffic_light_controller_tb;

reg clk;
reg reset;

wire red;
wire yellow;
wire green;

// DUT Instantiation
traffic_light_controller uut (
    .clk(clk),
    .reset(reset),
    .red(red),
    .yellow(yellow),
    .green(green)
);

// Clock Generation
always #5 clk = ~clk;

// Test Sequence
initial begin

    clk = 0;
    reset = 1;

    #10;
    reset = 0;

    #20;
    #20;
    #20;

    reset = 1;
    #10;
    reset = 0;

    #30;

    $finish;

end

// Monitor Output
initial begin
    $monitor("Time=%0t reset=%b RED=%b YELLOW=%b GREEN=%b",
              $time, reset, red, yellow, green);
end

endmodule

