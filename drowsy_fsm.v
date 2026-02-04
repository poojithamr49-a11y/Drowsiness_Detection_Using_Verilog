`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 24.07.2025 14:54:40
// Design Name: 
// Module Name: drowsy_fsm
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


module drowsy_fsm(
    input clk,
    input rst,
    input eye_closed,
    input timeout,
    output reg alert
    );
    reg[1:0]ps,ns;
    parameter IDLE=1,COUNTING=2,ALERT=3;
    always @(posedge clk or posedge rst)
    begin
     if(rst)
       ps<=IDLE;
       ps<=ns;
     end
     always @(*)
     case(ps)
     IDLE:begin
          ns=eye_closed?COUNTING:IDLE;
          end
     COUNTING:begin
              ns=timeout?ALERT:COUNTING;
              end
     ALERT:begin
           ns=eye_closed?ALERT:IDLE;
           end
     default:begin
           ns=IDLE;
           end
     endcase         
endmodule
