module RegisterFile #(
    parameter WORD_SIZE = 16,  // size of the register (default: 16bits)
    parameter REG_BITS  = 2    // size of the register ID (default: 2bits)
) (
    input clk,      // positive edge triggered clock
    input reset_n,  // asynchronous negative triggered reset

    input wr_enable,  // write enable (write operation is done only if the write enable is positive)

    input [REG_BITS-1:0] rd_reg1,  // read register ID 1
    input [REG_BITS-1:0] rd_reg2,  // read register ID 2
    input [REG_BITS-1:0] wr_reg,   // write reigister ID

    output [WORD_SIZE-1:0] rd_data1,  // read data 1
    output [WORD_SIZE-1:0] rd_data2,  // read data 2
    input  [WORD_SIZE-1:0] wr_data    // write data
);

// WRITE YOUR OWN CODE HERE
reg [WORD_SIZE-1:0] register_array [0 : (1 << REG_BITS) - 1];
integer i; 


assign rd_data1 = register_array[rd_reg1];
assign rd_data2 = register_array[rd_reg2]; //read logic

 
always @(posedge clk or negedge reset_n) begin
    if (!reset_n) begin
        for (i = 0; i < (1<< REG_BITS); i = i+1) begin
            register_array[i] <= 0;
        end
    end else begin
        if (wr_enable) begin
            register_array[wr_reg] <= wr_data;
        end
    end
end                
endmodule