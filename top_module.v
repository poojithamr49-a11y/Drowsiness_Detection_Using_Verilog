`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 24.07.2025 14:54:40
// Design Name: 
// Module Name: top_module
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


module top_module(
    input clk,
    input rst,
    input eye_closed,
    output alert
    );
    wire[2:0]count;
    wire timeout;
    
    blink_timer timer_inst(.clk(clk),.rst(rst),.eye_closed(eye_closed),.count(count),.timeout(timeout));
    drowsy_fsm fsm_inst(.clk(clk),.rst(rst),.eye_closed(eye_closed),.timeout(timeout),.alert(alert));
    
endmodule
