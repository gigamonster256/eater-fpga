`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/22/2026 06:57:06 PM
// Design Name: 
// Module Name: top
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


module top(
    input sysclk,
    input [3:0] sw,
    input [3:0] btn,
    output [3:0] led,
    output led6_r,
    output led6_g,
    output led6_b
    );
    
    reg [26:0] divider = 0;
    reg [3:0] led_divider = 0;
    
    always @(posedge sysclk) begin
      if(divider == 27'd124_999_999) begin
        divider <= 0;
        led_divider <= led_divider + 1;
      end else begin
        divider <= divider + 1;
      end
    end
    
    assign led6_r = sw[0];
    assign led6_g = btn[0];
    assign led6_b = btn[3];
    assign led = led_divider;
endmodule
