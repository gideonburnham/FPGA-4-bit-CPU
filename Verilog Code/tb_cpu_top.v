`timescale 1ns/1ps

module tb_cpu_top;

    reg        clk;
    reg        rst;
    reg  [3:0] sw;
    wire [6:0] hex0;
    wire [3:0] state_out;
    wire [3:0] rout_out;


    top uut (
        .clk       (clk),
        .rst       (rst),
        .sw        (sw),
        .hex0      (hex0),
        .state_out (state_out),
        .rout_out  (rout_out)
    );

    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end


    task run_sequence(input [3:0] test_sw);
        reg [3:0] exp_r1;
        reg [3:0] exp_r2;
        reg [3:0] exp_rout;
        reg [3:0] prev_state;
        integer   cyc;
        integer   errors;
    begin
        exp_r1     = 4'b0000;
        exp_r2     = 4'b0000;
        exp_rout   = 4'b0000;
        prev_state = 4'd0;
        errors     = 0;

        
        $display("RUNNING CPU SEQUENCE WITH STARTING SWITCHES sw = %b (0x%h / %0d)",
                 test_sw, test_sw, test_sw);
        
        $display("Cycle | State | sw   | exp_R1 | exp_R2 | exp_Rout | act_Rout | HEX0");
   

        
        rst = 1'b1;
        sw  = test_sw;
        @(posedge clk);
        #1;

        
        rst = 1'b0;

        for (cyc = 0; cyc <= 10; cyc = cyc + 1) begin
            $display("%5d |  S%0d   | %b |  %b  |  %b  |   %b   |   %b   | %b",
                     cyc, state_out, sw, exp_r1, exp_r2, exp_rout, rout_out, hex0);

            if (rout_out !== exp_rout) begin
                $display("MISMATCH at State S%0d: expected Rout=%b, got Rout=%b",
                         state_out, exp_rout, rout_out);
                errors = errors + 1;
            end

            prev_state = state_out;
            @(posedge clk);
            #1;

          
            if (rst) begin
                exp_r1   = 4'b0000;
                exp_r2   = 4'b0000;
                exp_rout = 4'b0000;
            end else begin
                case (prev_state)
                    4'd1:    exp_r1   = test_sw;                  
                    4'd2:    exp_r2   = 4'b0011;                  
                    4'd3:    exp_rout = (exp_r1 + exp_r2) & 4'hF; 
                    4'd4:    exp_r2   = exp_rout;                 
                    4'd5:    exp_rout = exp_r1 | exp_r2;          
                    4'd6:    exp_r1   = exp_rout;                 
                    4'd7:    exp_rout = ~exp_r1;                  
                    4'd8:    exp_r1   = exp_rout;                 
                    4'd9:    exp_rout = exp_r1 ^ exp_r2;          
                    default: ;
                endcase
            end
        end

       
        rst = 1'b1;
        @(posedge clk);
        #1;
        $display("RESET |  S%0d   | %b |  0000  |  0000  |   0000   |   %b   | %b",
                 state_out, sw, rout_out, hex0);
        if (state_out !== 4'd0 || rout_out !== 4'b0000) begin
            $display("MISMATCH on Reset: expected S0 and Rout=0000, got S%0d and Rout=%b",
                     state_out, rout_out);
            errors = errors + 1;
        end
        rst = 1'b0;

        if (errors == 0) begin
            $display("PASS: All states passed w/zero fialures for sw = %b.", test_sw);
        end else begin
            $display("FAIL: %0d failures detected for sw = %b.", errors, test_sw);
        end
    end
    endtask

    initial begin
        // Test Case 1 Starting value 1001
        run_sequence(4'b1001);

        // Test Case 2 Second starting value 0101
        run_sequence(4'b0101);

        $display("\ntest done.");
        $finish;
    end

endmodule