`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 21.10.2025 15:37:11
// Design Name: 
// Module Name: pcie_transaction_layer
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


module pcie_transaction_layer(
   input logic  clk,
   input logic  rst_n,
   input logic  send_req,
   input logic[7:0]      payload_in,
   output logic[127:0]   tlp_out,
   output logic          tlp_valid
    );
    
    typedef enum logic [1:0]{
    IDLE,HEADER,PAYLOAD,DONE
    }state_t;
    
    state_t state, next_state;
    
    logic [127:0] header;
    logic [127:0] payload;
    logic [127:0] tlp;
    logic         valid;
    
    always_ff @(posedge clk or negedge rst_n) begin
      if (!rst_n)
        state<=IDLE;
      else 
        state<=next_state;
    end 
    
    always_comb begin
       next_state = state;
       valid = 0;
       tlp   = 128'd0;
       case(state)
          IDLE: if(send_req) next_state = HEADER;
          HEADER: begin
                header = {32'h0000_0001, 32'h0000_0010, 64'hDEAD_BEEF_CAFE_BABE}; //TLP
                next_state = PAYLOAD;
                end
          PAYLOAD: begin 
                payload = {120'd0, payload_in};// pad payload randomization
                next_state = DONE;
                end
          DONE: begin
                tlp = header ^ payload;//xor header and payload just for example
                valid = 1;
                next_state = IDLE;
                end
       endcase
    end 
    
    assign tlp_out = tlp;
    assign tlp_valid = valid;   
endmodule
