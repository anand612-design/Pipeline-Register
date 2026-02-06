module pipe_reg #(
    parameter WIDTH = 32
)(
    input  wire clk,
    input  wire rst,

    input  wire [WIDTH-1:0] in_data,
    input  wire in_valid,
    output wire in_ready,

    output wire [WIDTH-1:0] out_data,
    output wire out_valid,
    input  wire out_ready
);

reg [WIDTH-1:0] data_reg;
reg valid_reg;

wire pass;

assign pass = ~valid_reg & in_valid;

assign out_data  = pass ? in_data : data_reg;
assign out_valid = pass | valid_reg;

assign in_ready = ~valid_reg | out_ready;

always @(posedge clk) begin
    if (rst) begin
        valid_reg <= 1'b0;
    end else if (in_ready) begin
        if (in_valid & ~out_ready) begin
            valid_reg <= 1'b1;
            data_reg  <= in_data;
        end else if (out_ready) begin
            valid_reg <= 1'b0;
        end
    end
end

endmodule
