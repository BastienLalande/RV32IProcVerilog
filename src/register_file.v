`define DATA_WIDTH 32
`define NUM_REGISTER 32


module register_file (
    input wire i_clk,
    input wire i_rst,
    input wire i_we,
    input wire [$clog2(`NUM_REGISTER)-1:0] i_rd_addr,
    input wire [`DATA_WIDTH-1:0] i_rd,
    input wire [$clog2(`NUM_REGISTER)-1:0] i_rs1_addr,     
    input wire [$clog2(`NUM_REGISTER)-1:0] i_rs2_addr,
    output wire [`DATA_WIDTH-1:0] o_rs1,     
    output wire [`DATA_WIDTH-1:0] o_rs2
);
    //32 Register 
    reg [`NUM_REGISTER-1:0] registers [`DATA_WIDTH-1:0];
    integer i;

    initial begin
        registers[0] = 0;
        registers[1] = 1;
        registers[2] = 2;
        registers[3] = 3;
        registers[4] = 4;
        registers[31] = 0;
    end

    //TODO
    
endmodule