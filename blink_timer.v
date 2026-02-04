`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 24.07.2025 14:54:40
// Design Name: 
// Module Name: blink_timer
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


module blink_timer(
    input clk,
    input rst,
    input eye_closed,
    output reg[2:0] count,
    output reg timeout
    );
    always @ (posedge clk or posedge rst)
    begin
     if(rst)
     begin
       count<=0;
       timeout<=0;
     end
     else if(eye_closed)
     begin
       if(count<4)
         count<=count+1;
       else
         timeout=1;
     end
     else
     begin
         count<=0;
         timeout<=0;     
     end
     end  
endmodule
