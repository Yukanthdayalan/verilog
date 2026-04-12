`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.04.2026 16:01:54
// Design Name: 
// Module Name: look_ahead_adder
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


module look_ahead_adder(
 input [3:0] A, B,
    input Cin,
    output [3:0] Sum,
    output Cout

    );
    wire [3:0] P, G;
    wire C1, C2, C3;
    
xor (P[0], A[0], B[0]);
xor (P[1], A[1], B[1]);
xor (P[2], A[2], B[2]);
xor (P[3], A[3], B[3]);

and (G[0], A[0], B[0]);
and (G[1], A[1], B[1]);
and (G[2], A[2], B[2]);
and (G[3], A[3], B[3]);

assign C1 = G[0] | (P[0] & Cin);
assign C2 = G[1] | (P[1] & G[0]) | (P[1] & P[0] & Cin);
assign C3 = G[2] | (P[2] & G[1]) | (P[2] & P[1] & G[0]) | (P[2] & P[1] & P[0] & Cin);
assign Cout = G[3] | (P[3] & G[2]) |(P[3] & P[2] & G[1]) |(P[3] & P[2] & P[1] & G[0])|(P[3] & P[2] & P[1] & P[0] & Cin);
full_adder fa1(A[0],B[0],Cin,Sum[0], );
full_adder fa2(A[1],B[1],C1,Sum[1],w2);
full_adder fa3(A[2],B[2],C2,Sum[2],w3);
full_adder fa4(A[3],B[3],C3,Sum[3],Cout);
endmodule
