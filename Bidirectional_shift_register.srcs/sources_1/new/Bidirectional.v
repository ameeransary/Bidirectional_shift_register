`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.10.2025 21:06:44
// Design Name: 
// Module Name: Bidirectional
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module BiDirectionalShiftRegister #(parameter N=4)(
input CLK, R, dir, Din,
output reg [N-1:0] Q);
always @(posedge CLK or posedge R) begin
if (R)
Q <= 0;
else begin
if (dir) 
Q <= {Din, Q[N-1:1]};
else 
Q <= {Q[N-2:0], Din};
end
end
endmodule