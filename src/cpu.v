`include "cpu_common.svh"
module cpu #(
    parameter DATA_W = 8
)(
    input wire [DATA_W-1:0] input_packet,
    input wire              input_valid,
    input wire              input_continuation,
    input wire              clk,      // clock
    input wire              rst_n     // reset_n - low to reset
);
    wire decode_out_t ds_out,ds_pr_out;
    wire [MEMORY_DATA_WIDTH-1:0] ms_out,ms_pr_out;
    wire ds_out_valid,ms_out_valid;

    decode_stage ds0(
        .ip(input_packet),
        .input_valid(input_valid),
        .input_continuation(input_continuation),
        .output_data(ds_out),
        .out_valid(ds_out_valid),
        .clk(clk),      // clock
        .rst_n(rst_n)     // reset_n - low to reset
    );
    // pipeline_register #(.DATA_W(DECODE_DATA_WIDTH))
    // pr0(
    //     .in_data(ds_out),
    //     .out_data(ds_pr_out),
    //     .clk(clk),
    //     .rst_n(rst_n),
    //     .we(ds_out_valid)
    // );
    mem_stage ms0(
        .read_addr(ds_out.addr),
        .read_data(ms_out),
        .read_valid(ms_out_valid),
        .write_addr(ds_out.addr),
        .write_data(ds_out.data),
        .rw(ds_out.rw_en &{ds_out_valid,ds_out_valid} ),
        .clk(clk),
        .rst_n(rst_n)
    );
    
    pipeline_register #(.DATA_W(MEMORY_DATA_WIDTH))
    pr1(
        .in_data(ms_out),
        .out_data(ms_pr_out),
        .clk(clk),
        .rst_n(rst_n),
        .we(ms_out_valid)
    );

endmodule