module mem_stage #(
    parameter DATA_W = 8,
    parameter ADDR_W = 8
)(
    // Reading the Icache
    input  reg [ADDR_W-1:0] read_addr,    // Dedicated inputs
    output reg [DATA_W-1:0] read_data,   // Dedicated outputs
    output reg read_valid,
    // Programming the Icache
    input wire [ADDR_W-1:0] write_data,  // IOs: Output path
    input wire [DATA_W-1:0] write_addr,   // IOs: Enable path 

    input  wire [1:0]      rw,      // always 1 when the design is powered, so you can ignore it
    input  wire       clk,      // clock
    input  wire       rst_n     // reset_n - low to reset
);

    reg [DATA_W-1:0] mem [0:(1<<ADDR_W)-1];
    // wire [DATA_W-1:0] read_wire;
    always @(posedge clk) begin
        if (rw[0]) begin
            mem[write_addr] <= write_data;
            // read_wire <= 8'hff;
            // read_data<=8'hzz;
        end
        else if(rw[1]) begin
            read_valid <= 1;
            read_data <= mem[read_addr];
        end
        else begin
            // read_data <= mem[read_addr];
            read_valid <= 0;
        end
    end

    always @(*) begin
        if(rw[1]) begin
        end
        else begin
            // read_data = 8'bz;
        end
    end

    // assign read_data = read_wire;

endmodule