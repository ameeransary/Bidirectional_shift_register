`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.10.2025 21:08:45
// Design Name: 
// Module Name: Bidirectional_tb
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


module BiDirectionalShiftRegister_tb;
reg CLK=0, R, dir, Din;
wire [3:0] Q;
always #10 CLK = ~CLK;
BiDirectionalShiftRegister dut(.CLK(CLK), .R(R), .dir(dir), .Din(Din), .Q(Q));
initial 
begin
R = 1; dir = 0; Din = 0;
#20 R = 0;
dir = 0;
Din = 1; 
#20;Din = 0; 
#20;Din = 1; 
#20;dir = 1; Din = 1; 
#20;Din = 0; 
#20;Din = 1; 
#20;
#50 $finish;
end
endmodule
