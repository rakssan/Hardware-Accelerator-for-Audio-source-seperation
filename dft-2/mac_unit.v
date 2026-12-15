`timescale 1ns/1ps
module mac_unit (
    input wire clk,
    input wire rst_n,
    input wire clear,
    input wire en,
    input wire signed [7:0] x,
    input wire signed [7:0] w,
    output reg signed [31:0] acc
);

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            acc <= 32'sd0;
        end else if (clear) begin
            acc <= 32'sd0;
        end else if (en) begin
            acc <= acc + (x * w);
        end
    end

endmodule
