module mux_4to1(i,s,y);
  input [3:0]i;   //i0,i1,i2,i3
  input [1:0]s;    //selection line =. s0,s1
  output reg y;
  always @(*) begin 
    if (s==2'b00)     y=i[0];
    else if(s==2'b01) y=i[1];
    else if (s==2'b10) y=i[2];
    else if (s==2'b11) y=i[3];
    else                y=1'bx;
  end
endmodule
