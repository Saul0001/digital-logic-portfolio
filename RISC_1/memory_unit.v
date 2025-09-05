module memory_unit
#(
    parameter word_size = 8, memory_size = 256
)
(
    output [word_size - 1 : 0] data_out,
    input [word_size  -1 : 0] data_in, address,
    input clk, write
);
    reg [word_size - 1 : 0] memory [memory_size - 1 : 0];
    assign data_out = memory[address];
    always @(posedge clk) begin
        if (write) begin
            memory[address] = data_in;
        end
    end

endmodule