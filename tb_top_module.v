`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 24.07.2025 19:38:35
// Design Name: 
// Module Name: tb_top_module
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


module tb_top_module;
     reg clk;
     reg rst;
     reg eye_closed;
     wire alert;
     
     top_module dut(.clk(clk),.rst(rst),.eye_closed(eye_closed),.alert(alert));
     initial 
     begin
        rst=1;
        clk=0;
     end
     always #1 clk=~clk;
     initial begin
         #1 rst=0;
         //for eye_closed<4sec
         #2 eye_closed=1;
         #2 eye_closed=0;
         // eye_closed>4sec
         #3 eye_closed=1;
         #5 eye_closed=0;
         //eye_closed >>4sec
         #5 eye_closed=1;
         #7 eye_closed=0;
         #5 $finish;
     end     
endmodule
