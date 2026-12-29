module alu (
    input  wire [3:0] a,
    input  wire [3:0] b,
    input  wire [1:0] alu_op,
    output reg  [3:0] y_out,
    output reg  [4:0] add_sum_5b
);



    always @(*) begin
        add_sum_5b = {1'b0, a} + {1'b0, b};
        case (alu_op)
            2'b00:   y_out = add_sum_5b[3:0];
            2'b01:   y_out = a | b;
            2'b10:   y_out = ~a;
            2'b11:   y_out = a ^ b;
            default: y_out = 4'b0000;
        endcase
    end

endmodule