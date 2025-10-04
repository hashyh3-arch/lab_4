`include "opcodes.v"

module ControlUnit (
    // DEFINE THE INTERFACE OF THE CONTROL UNIT HERE
    input  wire [3:0] opcode_i,
    input  wire [5:0] funct_i,

    
    output reg        RegWrite_o,
    output reg        ALUSrc_o,
    output reg [3:0]  ALUOp_o,
    output reg        Jump_o,
    output reg        LHI_o,
    output reg        Interrupt_o

);

// ADD YOUR CODE HERE
always @(*) begin       
        RegWrite_o  = 1'b0; 
        ALUSrc_o    = 1'b0; 
        ALUOp_o     = `ALU_OP_ADD;  
        Jump_o      = 1'b0;
        LHI_o       = 1'b0; 
        Interrupt_o = 1'b0; 
    case (opcode_i)
            `OPCODE_RTYPE: begin 
                case (funct_i)
                    `FUNC_ADD: begin 
                        RegWrite_o = 1'b1; 
                    end
                    `FUNC_WWD: begin 
                        Interrupt_o = 1'b1; 
                    end
                endcase
            end
            
            `OPCODE_ADI: begin 
                RegWrite_o = 1'b1; 
                ALUSrc_o   = 1'b1; 
            end

            `OPCODE_LHI: begin 
                RegWrite_o = 1'b1; 
                LHI_o      = 1'b1; 
            end

            `OPCODE_JMP: begin 
                Jump_o = 1'b1; 
            end
        endcase
    end

endmodule

    
