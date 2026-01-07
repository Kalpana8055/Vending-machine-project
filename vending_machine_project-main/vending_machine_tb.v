module tb;
 reg clk,reset;reg [1:0]in;
 wire out;wire [1:0]change;
 
 vending_machine vm(clk,reset,in,out,change);
 always #5 clk=~clk;
 initial begin
 $dumpfile("vending_machine.vcd");
 $dumpvars(0,tb);
 
 reset= 1;
 clk=0;
 
 #6 reset=0;
 in=1;
 #11 in=1;
 #16 in=1;
 #25 $finish;
 end
 endmodule