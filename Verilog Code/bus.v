module bus (
    input  wire [1:0] bus_sel,     
    input  wire [3:0] ext_switches,
    input  wire [3:0] rout_in,     
    output reg  [3:0] bus_out      
);

 

    always @(*) begin
        case (bus_sel)
            2'b00:   bus_out = 4'b0000;
            2'b01:   bus_out = ext_switches;
            2'b10:   bus_out = 4'b0011;
            2'b11:   bus_out = rout_in;
            default: bus_out = 4'b0000;
        endcase
    end

endmodule