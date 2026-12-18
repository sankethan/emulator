typedef struct packed {
    logic [1:0] pin_no;
    logic [2:0] no_of_bits;
    logic [2:0] instruction;
} mem_row_t;


module icache #(
    parameter DATA_W = 8,
    parameter ADDR_W = 8
)(
    // Reading the Icache
    input  wire [ADDR_W-1:0] read_addr,    // Dedicated inputs
    output reg [DATA_W-1:0] read_data,   // Dedicated outputs
    // Programming the Icache
    input wire [ADDR_W-1:0] write_data,  // IOs: Output path
    input wire [DATA_W-1:0] write_addr,   // IOs: Enable path 

    input  wire       we,      // always 1 when the design is powered, so you can ignore it
    input  wire       clk,      // clock
    input  wire       rst_n     // reset_n - low to reset
);

    mem_row_t mem [0:(1<<ADDR_W)-1];
    mem_row_t read_wire;
    always @(posedge clk) begin
        if (we) begin
            mem[write_addr] <= write_data;
            // read_wire <= 8'hff;
        end
        // else begin
            // read_data <= mem[read_addr];
        // end
    end

    always @(*) begin
        if(!we) begin
            read_wire = mem[read_addr];
            read_data = mem[read_addr];
        end
        else begin
            read_data = 8'bz;
            read_wire = 8'bz;
        end
    end

    // assign read_data = read_wire;

endmodule