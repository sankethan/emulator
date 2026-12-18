/*
 * Copyright (c) 2024 Your Name
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

typedef struct packed {
    logic [7:0] data;
    logic valid;
    logic continuation;
} spi_to_cpu_t;

module tt_um_example (
    input  wire [7:0] ui_in,    // Dedicated inputs
    output wire [7:0] uo_out,   // Dedicated outputs
    input  wire [7:0] uio_in,   // IOs: Input path
    output wire [7:0] uio_out,  // IOs: Output path
    output wire [7:0] uio_oe,   // IOs: Enable path (active high: 0=input, 1=output)
    input  wire       ena,      // always 1 when the design is powered, so you can ignore it
    input  wire       clk,      // clock
    input  wire       rst_n     // reset_n - low to reset
);

wire _unassigned = &{ui_in,uio_in,ena,clk,rst_n};

spi_to_cpu_t spi_to_cpu;
assign uo_out[7:2] = 6'b0;
assign uo_out[1]=_unassigned;
assign uio_out = 8'b0;
assign uio_oe = 8'b0;
	// icache icache0 (
    // 	.read_addr(ui_in),
    // 	.read_data(),
    // 	.write_addr(),
    // 	.write_data(),
    // 	.we(),
    // 	.clk(clk),
	// 	.rst_n(rst_n)
  	// );
  	// dcache dcache0 (
    // 	.read_addr(uio_in),
    // 	.read_data(),
    // 	.write_addr(),
    // 	.write_data(),
    // 	.we(),
    // 	.clk(clk),
    // 	.rst_n(rst_n)
  	// );

    spi_controller spic (
        .mosi(ui_in[0]),
        .miso(uo_out[0]),
        .en(ui_in[1]),
        .clk(clk),
        .rst_n(rst_n),
        .out_byte(spi_to_cpu.data),
        .out_valid(spi_to_cpu.valid),
        .out_continuation(spi_to_cpu.continuation)
    );

    cpu cpu0(
        .input_packet(spi_to_cpu.data),
        .input_valid(spi_to_cpu.valid),
        .input_continuation(spi_to_cpu.continuation),
        .clk(clk),
        .rst_n(rst_n)
    );



endmodule
