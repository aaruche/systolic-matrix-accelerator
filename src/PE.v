/* 

Processing Element ( Qty = 4) 
- 1 Product reg and 1 Accum reg 
- Forwarding reg x 2 for both A and B (forwards to the next PE horizontally/vertically)
- Priority of flags : rst_n > accum_clr > PE_valid > valid_A/B or mult_reg_valid

*/
module PE (
    input clk, 
    input rst_n,
    input pe_valid, 
    

    input signed [7:0] A , 
    input signed [7:0] B ,  
    output signed [31:0] C ,


    input accum_clr,                         // begin a new matrix multiplication / clear the previous C result 

    output signed [7:0] A_forw_op,           // corresponding 8 bit forwarding output for A/B_forw_reg (F1) 
    output signed [7:0] B_forw_op,

    // Completion token (added for the controller, SPEC COMP-5).
    // pe_last marks the job's final operand pair; it travels with that
    // pair through the product and accumulate stages. acc_last pulses
    // for one cycle after the final product has been added, so C is
    // final while acc_last is high.
    input  pe_last,
    output acc_last

);
 reg signed [15:0] mult_reg ; 
 reg mult_valid_reg;                         // whether the product stored in mult_reg is valid and should be accumulated (F3)
 
 reg signed [31:0] accum_reg ; 

 reg last_reg;                               // pe_last, aligned with mult_reg / mult_valid_reg
 reg acc_last_reg;                           // pe_last, aligned with accum_reg
 
 // Fowards operands to the neighboring PE 
 reg signed [7:0] A_forw_reg ;
 reg signed[7:0] B_forw_reg ;

     // Operands Forwarding               
always @(posedge clk) begin
    if (!rst_n) begin 
        A_forw_reg  <= 8'b0;
        B_forw_reg  <= 8'b0;
    end 

    else if (pe_valid && !accum_clr) begin 
        A_forw_reg <= A; 
        B_forw_reg <= B; 
    end 
    // inffered latch since accum_clr condition not included ? 
    // Need to firgure out what would happen to the forw_registers if Accum_clr is hi and PE_valid = 0/1 
end 

// Operands forwarding 
assign A_forw_op = A_forw_reg ;
assign B_forw_op = B_forw_reg ;

// Product Pipeline Stage
always @(posedge clk) begin
    if (!rst_n) begin
        mult_reg       <= 16'b0;
        mult_valid_reg <= 1'b0;
        last_reg       <= 1'b0;
    end
    else if (accum_clr) begin
        mult_reg       <= 16'b0;
        mult_valid_reg <= 1'b0;
        last_reg       <= 1'b0;
    end
    else if (pe_valid) begin
        mult_reg       <= A * B;
        mult_valid_reg <= 1'b1;
        last_reg       <= pe_last;
    end
    else begin
        mult_valid_reg <= 1'b0;  // Bubble; previous product can still be accumulated on this edge
        last_reg       <= 1'b0;
    end
end 

// Accumulation Stage 
always @(posedge clk) begin 
    if (!rst_n) begin 
        accum_reg   <= 32'b0; 
    end 
    else if (accum_clr) begin 
        accum_reg   <= 32'b0; 
    end 
    
    else if (mult_valid_reg) begin 
        accum_reg   <= accum_reg + mult_reg  ;  
    end 

end 

// Token leaves the accumulate stage on the same edge as the final add.
always @(posedge clk) begin
    if (!rst_n || accum_clr)
        acc_last_reg <= 1'b0;
    else
        acc_last_reg <= last_reg;
end
assign acc_last = acc_last_reg;
// connecting the accum reg to the final C 
assign C = accum_reg ; 



endmodule