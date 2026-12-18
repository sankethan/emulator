`ifndef COMMON_SVH
`define COMMON_SVH

    // parameter   DECODE_DATA_WIDTH = 28;
    parameter   MEMORY_DATA_WIDTH = 8;
    typedef enum logic[7:0]{
        NOP   = 8'h00,
        READ  = 8'ha5,
        WRITE = 8'h5a
    } opcode_t;
    typedef enum logic[1:0]{
        IDLE,
        OPCODE_RECIEVED,
        ADDR_RECIEVED,
        DATA_RECIEVED
    } state_t;

    typedef struct packed {
        logic[7:0] addr;
        logic[7:0] data;
        opcode_t   opcode;
        logic [1:0]_dummy;
        logic [1:0] rw_en;
    } decode_out_t;

    

`endif