`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10.04.2026 22:04:42
// Design Name: 
// Module Name: full_subractor_using_half_subractor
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


module full_subractor_using_half_subractor(
input a,b,borrow_in,
output difference,borrow_out
    );
    wire w1,w2,w3;
    half_subractor hs1(.a(a),.b(b),.difference(w1),.borrow(w2));
     half_subractor hs2(.a(w1),.b(borrow_in),.difference(difference),.borrow(w3));
     or(borrow_out,w2,w3);
    
    
endmodule
