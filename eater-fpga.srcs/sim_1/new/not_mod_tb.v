`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/22/2026 06:29:45 PM
// Design Name: 
// Module Name: not_mod_tb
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


module not_mod_tb(

    );
    
    reg in;
    wire out;
    
    not_mod ins1(in, out);
    
    initial begin
        in = 1'b0;
        #10;
        
        repeat(5) begin
            in = ~in;
            #10;
        end
        
        $finish; // End simulation
    end
endmodule
