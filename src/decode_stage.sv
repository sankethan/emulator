`include "cpu_common.svh"
module decode_stage #(
    parameter INP_W = 8,
    parameter OUT_W = 6
)(
    input wire [INP_W-1:0]  ip,
    input wire              input_valid,
    input wire              input_continuation,

    output decode_out_t            output_data,  
    output reg             out_valid,
    input wire              clk,      // clock
    input wire              rst_n     // reset_n - low to reset
);
    // assign output_data.data   = (input_valid)?((input_continuation)?ip:8'hff):(8'h0);
    state_t curr_state = IDLE; 
    state_t nxt_state  ;

    always_ff @(posedge clk)begin
        output_data._dummy <= 2'b0;
        curr_state <= nxt_state;
        case (curr_state)
            IDLE: begin
                if(input_valid)begin
                    if(!input_continuation)begin
                        nxt_state = OPCODE_RECIEVED;
                        case(ip)
                            NOP: output_data.rw_en = 2'b00;
                            READ: output_data.rw_en = 2'b10;
                            WRITE: output_data.rw_en = 2'b01;
                            default: output_data.rw_en = 2'b00;
                        endcase
                        output_data.opcode = opcode_t'(ip);
                    end
                    else nxt_state = IDLE;
                    out_valid<=0;
                end
                else begin
                    nxt_state = IDLE;
                    out_valid<=0;
                end
            end
            OPCODE_RECIEVED: begin
                if(input_valid & input_continuation )begin
                    nxt_state = ADDR_RECIEVED;
                    case(output_data.opcode)
                        NOP: out_valid <= 0;
                        READ: out_valid <= 1;
                        WRITE: out_valid <= 0;
                        default: out_valid <=0;
                    endcase
                    output_data.addr = ip;
                end
                else if(input_valid & (!input_continuation))begin
                    nxt_state = OPCODE_RECIEVED;
                    case(ip)
                        NOP: output_data.rw_en = 2'b00;
                        READ: output_data.rw_en = 2'b10;
                        WRITE: output_data.rw_en = 2'b01;
                        default: output_data.rw_en = 2'b00;
                    endcase
                    output_data.opcode = opcode_t'(ip);
                    out_valid<=0;
                end
                else begin
                    nxt_state = OPCODE_RECIEVED;
                    out_valid<=0;
                end
            end

            ADDR_RECIEVED: begin
                if(input_valid & input_continuation )begin
                    nxt_state = DATA_RECIEVED;
                    case(output_data.opcode)
                        NOP: out_valid <= 0;
                        READ: begin
                            out_valid <= 1;
                            output_data.addr = output_data.addr+1;
                        end
                        WRITE: begin 
                            out_valid <= 1;
                        end
                        default: out_valid <=0;
                    endcase
                    output_data.data = ip;
                end
                else if(input_valid & (!input_continuation))begin
                    nxt_state = OPCODE_RECIEVED;
                    case(ip)
                        NOP: output_data.rw_en <= 2'b00;
                        READ: output_data.rw_en <= 2'b10;
                        WRITE: output_data.rw_en <= 2'b10;
                        default: output_data.rw_en <= 2'b00;
                    endcase
                    output_data.opcode = opcode_t'(ip);
                    out_valid<=0;
                    
                end
                else begin
                    nxt_state = ADDR_RECIEVED;
                    out_valid<=0;
                end
            end
            DATA_RECIEVED: begin
                if(input_valid & input_continuation )begin
                    nxt_state = DATA_RECIEVED;
                    case(output_data.opcode)
                        NOP: out_valid = 0;
                        READ: out_valid = 1;
                        WRITE: out_valid = 1;
                        default: out_valid =0;
                    endcase
                    output_data.data = ip;
                    output_data.addr = output_data.addr+1;
                end
                else if(input_valid & (!input_continuation))begin
                    nxt_state = OPCODE_RECIEVED;
                    case(ip)
                        NOP: output_data.rw_en = 2'b00;
                        READ: output_data.rw_en = 2'b10;
                        WRITE: output_data.rw_en = 2'b10;
                        default: output_data.rw_en = 2'b00;
                    endcase
                    output_data.opcode = opcode_t'(ip);
                    out_valid<=0;
                end
                else begin
                    nxt_state = DATA_RECIEVED;
                    out_valid<=0;
                end
            end

            default: nxt_state<=nxt_state;
        endcase
    end


endmodule