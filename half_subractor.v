`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10.04.2026 21:43:53
// Design Name: 
// Module Name: half_subractor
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


module half_subractor(
input a,b,
output difference,borrow
    );
    wire w1;
    xor(difference,a,b);
    not (w1,a);
    and (borrow,w1,b);
endmodule
