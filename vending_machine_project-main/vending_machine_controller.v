// Code your design here
module vending_machine (
 input clk,reset,input [1:0]in,output reg out,output reg[1:0]change
 );
 parameter S0=2'b00;
 parameter S1=2'b01;//5 rs
 parameter S2=2'b10;//10 rs
 
 reg[1:0]c_state,next_state;
 
 always@ (posedge clk)
 begin
 if(reset==1)
 begin 
 c_state=0;
 next_state=0;
 change=2'b00;
 end
 else
 c_state=next_state;
 case(c_state)
 S0:
 if(in==0)
 begin
 next_state=S0;
 out=0;
 change=2'b00;
 end
 else if(in == 2'b01)
 begin 
 next_state=S1;
 out=0;
 change=2'b00;
 end
 else if(in==2'b10)
 begin
 next_state=S2;
 out=0;
 change=2'b00;
 end
 S1:
 if(in==0)
 begin
 next_state=S0;
 out=0;
 change=2'b01;
 end
 else if(in==2'b01)
 begin
 next_state=S2;
 out=0;
 change=2'b00;
 end
 else if(in==2'b10)
 begin
 next_state=S0;
 out = 1;
 change=2'b00;
 end
 S2:
 if(in==0)
 begin
 next_state=S0;
 out=0;
 change=2'b10;
 end
 else if( in==2'b01)
 begin
 next_state=S0;
 out=1;
 change=2'b00;
 end
 else if(in==2'b10)
 begin
 next_state=S0;
 out=1;
 change=2'b01;
 end
 endcase
 end
endmodule