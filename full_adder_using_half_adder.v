`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10.04.2026 21:35:14
// Design Name: 
// Module Name: full_adder_using_half_adder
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


module full_adder_using_half_adder(
input a,b,carry_in,
output sum,carry_out
    );
    wire w1,w2,w3;
    half_adder ha1(.a(a),.b(b),.sum(w1),.carry(w2));
    half_adder ha2(.a(w1),.b(carry_in),.sum(sum),.carry(w3));
    or(carry_out,w2,w3);
    
endmodule
