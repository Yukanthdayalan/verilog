`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10.04.2026 21:50:10
// Design Name: 
// Module Name: full_subractor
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


module full_subractor(
input a,b,borrow_in,
output difference,borrow_out
    );
    wire w1,w2,w3,w4,w5;
    xor x1(w1,a,b);
    xor x2(difference,w1,borrow_in);
    not n1(w2,a);
    not n2(w3,w1);
    and a1(w4,w2,b);
    and a2(w5,w3,borrow_in);
    or(borrow_out,w4,w5);
    
endmodule
