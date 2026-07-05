`timescale 1ns / 1ps

module MealyMachine_tb;

    reg clk, rst, in;
    
    wire [2:0] state;
    wire next_out, out;
    
    reg [64:0] p_state, n_state;
    
    MealyMachine ml(.clk(clk),
                    .rst(rst),
                    .in(in),
                    .state(state),
                    .next_out(next_out),
                    .out(out));
                    
    initial clk = 0;
    always #5 clk = ~clk;
    
    always@(*) begin
    
        case(state)
        
            3'b000 : p_state = "A";
            3'b001 : p_state = "B";
            3'b010 : p_state = "C";
            3'b011 : p_state = "D";
            3'b100 : p_state = "E";
            
            default : p_state = "UNKNOWN";
        
        endcase
        
        case(ml.next_state)
        
            3'b000 : n_state = "A";
            3'b001 : n_state = "B";
            3'b010 : n_state = "C";
            3'b011 : n_state = "D";
            3'b100 : n_state = "E";
            
            default : n_state = "UNKNOWN";
        
        endcase
    
    end
    
    initial begin
    
    rst = 1;
    in = 0;
    #10;
    
    rst = 0;
    
    @(negedge clk)
    in = 1;
    #1;
    $display("Present State = %s | Input = %b | Next State = %s | Next_State_Output = %b | Output = %b", p_state, in, n_state, next_out, out);
    
    @(negedge clk)
    in = 0;
    #1;
    $display("Present State = %s | Input = %b | Next State = %s | Next_State_Output = %b | Output = %b", p_state, in, n_state, next_out, out);
    
    @(negedge clk)
    in = 1;
    #1;
    $display("Present State = %s | Input = %b | Next State = %s | Next_State_Output = %b | Output = %b", p_state, in, n_state, next_out, out);
    
    @(negedge clk)
    in = 0;
    #1;
    $display("Present State = %s | Input = %b | Next State = %s | Next_State_Output = %b | Output = %b", p_state, in, n_state, next_out, out);
    
    @(negedge clk)
    in = 0;
    #1;
    $display("Present State = %s | Input = %b | Next State = %s | Next_State_Output = %b | Output = %b", p_state, in, n_state, next_out, out);
    
    end    
    
endmodule
