module pipeline_register #(
    parameter DATA_W = 8
)(
    // Reading the Icache
    input  wire [DATA_W-1:0] in_data,    // Dedicated inputs
    output wire [DATA_W-1:0] out_data,   // Dedicated outputs 

    input  wire       we,      // clock
    input  wire       clk,      // clock
    input  wire       rst_n     // reset_n - low to reset
);

    reg [DATA_W-1:0] internal_register;

    always @(posedge clk) begin
        if(we)begin
            internal_register <= in_data;
        end
    end

    assign out_data = internal_register;

    // assign read_data = read_wire;

endmodule