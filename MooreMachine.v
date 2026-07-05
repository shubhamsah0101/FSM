`timescale 1ns / 1ps

module MooreMachine(

    input clk, rst,
    input in,
    
    output [2:0] state,
    output reg out

    );
    
    reg [2:0] current_state;    
    reg [2:0] next_state;
    
    assign state = current_state;
    
    parameter A = 3'b000,
              B = 3'b001,
              C = 3'b010,
              D = 3'b011,
              E = 3'b100;
    
    always@(posedge clk or posedge rst) begin
    
        if (rst)
            current_state <= A;        
        else
            current_state <= next_state;
    
    end
    
    always@(*) begin
    
        case(current_state)
        
            A : begin next_state = in ? C : B; end
            B : begin next_state = in ? D : B; end
            C : begin next_state = in ? C : E; end
            D : begin next_state = in ? C : E; end
            E : begin next_state = in ? D : C; end
            
            default : begin next_state = A; end                    
        
        endcase
    
    end
    
    always@(*) begin
    
        case(current_state)
        
            A : out = 1'b0;
            B : out = 1'b0;
            C : out = 1'b0;
            D : out = 1'b0;
            E : out = 1'b1;
            
            default : out = 1'b0;
        
        endcase
    
    end
    
endmodule