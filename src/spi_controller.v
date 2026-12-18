module spi_controller(
    input  wire mosi,       // Dedicated inputs
    output reg miso,        // Dedicated outputs
    input  wire       en,      // always 1 when the design is powered, so you can ignore it
    input  wire       clk,      // clock
    input  wire       rst_n,     // reset_n - low to reset
    
    output wire [7:0] out_byte,
    output wire out_valid,
    output wire out_continuation
);

    reg [7:0] in_buffer;
    reg [7:0] in_shift_reg;

    reg [2:0]pointer = 0;

    reg new_byte = 0;
    reg is_continuous = 0;

    reg running_check = 0;

    assign miso = 1;
    always @(posedge clk) begin
        if(!en) begin
            
            in_shift_reg[7-pointer] <= mosi;
            pointer <= pointer +1;
            if(pointer == 3'h7)begin
                new_byte <= 1;
                running_check <=1;
                is_continuous <= running_check;
                // in_buffer <= in_shift_reg;
            end
            else begin
                new_byte <=0;
                is_continuous <= 'b0;
            end
        end
        else begin
            running_check <=0;
            pointer <= 0;
            new_byte <=0;
            is_continuous <=0;
        end
    end

    

    assign out_valid = new_byte;
    assign out_byte = (new_byte)?in_shift_reg:8'h0;
    assign out_continuation = is_continuous;

endmodule