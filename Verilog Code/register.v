module register (
    input  wire  clk,      
    input  wire  rst,      
    input  wire  en,       
    input  wire [3:0] d_in,     
    output reg  [3:0] q_out     
);

   
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            q_out <= 4'b0000;   
        end else if (en) begin
            q_out <= d_in;      
        end
        
    end

endmodule