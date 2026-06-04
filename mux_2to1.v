module mux_2to1(i,s,y);
input [1:0]i;
input s;
output reg y;
always @(*)
begin
if(s==1'b0)y=i[0];
else if (s==1'b1) y=i[1];
else y=1'bx;
end
endmodule
