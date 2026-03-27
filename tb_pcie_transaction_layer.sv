`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 21.10.2025 18:45:14
// Design Name: 
// Module Name: tb_pcie_transaction_layer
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


module tb_pcie_transaction_layer;
    logic clk,rst_n,send_req;
    logic[7:0] payload_in;
    logic[127:0] tlp_out;
    logic tlp_valid;
    
   //DUT instantiation 
   pcie_transaction_layer dut(
       .clk(clk),
       .rst_n(rst_n),
       .send_req(send_req),
       .payload_in(payload_in),
       .tlp_out(tlp_out),
       .tlp_valid(tlp_valid)
     );
      
    //clock generation
    initial clk=0;
    always #5 clk=~clk;
    
    //testbench stimulus
    initial begin
       rst_n = 0;
       send_req = 0;
       payload_in = 8'd0;
       #20 rst_n = 1;
       
     repeat(20) begin
          @(posedge clk);
          payload_in = $urandom_range(0,127);//random range payload
          send_req = 1;
          @(posedge clk);
          send_req = 0;
         // wait for valid TLP 
         wait (tlp_valid == 1);
         $display("Generated TLP value: %h",tlp_out );
     end
     
     $display("Simulation is Completed");
     $finish;
   end  
endmodule
