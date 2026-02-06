`timescale 1ns/1ps

module pipe_reg_tb;

parameter WIDTH = 32;

reg clk;
reg rst;

reg  [WIDTH-1:0] in_data;
reg  in_valid;
wire in_ready;

wire [WIDTH-1:0] out_data;
wire out_valid;
reg  out_ready;

pipe_reg #(WIDTH) dut (
    .clk(clk),
    .rst(rst),
    .in_data(in_data),
    .in_valid(in_valid),
    .in_ready(in_ready),
    .out_data(out_data),
    .out_valid(out_valid),
    .out_ready(out_ready)
);

always #5 clk = ~clk;

  
initial begin
  
  $dumpfile("reg.vcd");
  $dumpvars(0,pipe_reg_tb);
end
integer i;

initial begin
    clk = 0;
    rst = 1;

    in_data = 0;
    in_valid = 0;
    out_ready = 0;

    #20;
    rst = 0;

    out_ready = 1;

    for (i = 0; i < 20; i = i + 1) begin
        @(posedge clk);
        in_valid = 1;
        in_data = i + 1;
    end

    @(posedge clk);
    in_valid = 0;

    #50;

    out_ready = 0;

    #40;

    out_ready = 1;

    for (i = 20; i < 40; i = i + 1) begin
        @(posedge clk);
        in_valid = 1;
        in_data = i + 1;
    end

    @(posedge clk);
    in_valid = 0;

    #100;

    $finish;
end

endmodule
