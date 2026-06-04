// mux_8to1
`include "mux_2to1.v"
`include "mux_4to1.v"
module mux_8to1(i,s,y);
  input [7:0]i;   
  input [2:0]s;    
  output  y;
  wire n1,n2;
  mux_4to1 u1(.i(i[3:0]),.s(s[1:0]),.y(n1));
  mux_4to1 u2(.i(i[7:4]),.s(s[1:0]),.y(n2));
  mux_2to1 u3(.i({n1,n2}),.s(s[2]),.y(y));  
endmodule
