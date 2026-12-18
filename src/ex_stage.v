localparam [7:0] NOP   = 8'h00,
                 READ  = 8'h5a,
                 WRITE = 8'ha5;

typedef struct packed {
    logic [7:0] opcode;
    logic [7:0] data;
} ex_out_t;

module decode_stage #(
    parameter INP_W = 16,
    parameter OUT_W = 6
)(
    input wire [INP_W-1:0]  ip,

    output ex_out_t            output_data,  

    input wire              clk,      // clock
    input wire              rst_n     // reset_n - low to reset
);
    
    
    always @(posedge clk) begin
    
    end


endmodule