module control_unit (
    input  wire       clk,
    input  wire       rst,
    output reg  [3:0] state,
    output reg  [1:0] bus_sel,
    output reg        en_r1,
    output reg        en_r2,
    output reg        en_rout,
    output reg  [1:0] alu_op
);

    localparam [3:0]
        S0 = 4'd0,
        S1 = 4'd1,
        S2 = 4'd2,
        S3 = 4'd3,
        S4 = 4'd4,
        S5 = 4'd5,
        S6 = 4'd6,
        S7 = 4'd7,
        S8 = 4'd8,
        S9 = 4'd9;

    localparam [1:0]
        ALU_ADD = 2'b00,
        ALU_OR  = 2'b01,
        ALU_NOT = 2'b10,
        ALU_XOR = 2'b11;

		  // determines what state the cpu is in
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= S0;
        end else if (state < S9) begin
            state <= state + 4'd1;
        end else begin
            state <= S9;
        end
    end
	 
		//determines what the cpu does in that state
    always @(*) begin
        bus_sel = 2'b00;
        en_r1   = 1'b0;
        en_r2   = 1'b0;
        en_rout = 1'b0;
        alu_op  = ALU_ADD;

        case (state)
            S0: begin
                bus_sel = 2'b00;
                en_r1   = 1'b0;
                en_r2   = 1'b0;
                en_rout = 1'b0;
                alu_op  = ALU_ADD;
            end
            S1: begin
                
                bus_sel = 2'b01;
                en_r1   = 1'b1;
                en_r2   = 1'b0;
                en_rout = 1'b0;
            end
            S2: begin
               
                bus_sel = 2'b10;
                en_r1   = 1'b0;
                en_r2   = 1'b1;
                en_rout = 1'b0;
            end
            S3: begin
                
                alu_op  = ALU_ADD;
                en_rout = 1'b1;
            end
            S4: begin
            
                bus_sel = 2'b11;
                en_r2   = 1'b1;
            end
            S5: begin
                
                alu_op  = ALU_OR;
                en_rout = 1'b1;
            end
            S6: begin
                
                bus_sel = 2'b11;
                en_r1   = 1'b1;
            end
            S7: begin
               
                alu_op  = ALU_NOT;
                en_rout = 1'b1;
            end
            S8: begin
               
                bus_sel = 2'b11;
                en_r1   = 1'b1;
            end
            S9: begin
                
                alu_op  = ALU_XOR;
                en_rout = 1'b1;
            end
            default: begin
                bus_sel = 2'b00;
                en_r1   = 1'b0;
                en_r2   = 1'b0;
                en_rout = 1'b0;
                alu_op  = ALU_ADD;
            end
        endcase
    end

endmodule