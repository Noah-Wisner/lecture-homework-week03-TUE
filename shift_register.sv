module shift_register #(parameter DIRECTION = 1) (
    input wire Clk,
    input wire rst,         //reset: set to all zeros
    input wire data,
    input wire wr_en,       //write-enable: 1 = shift in new bit (data)
    output reg [31:0] out
);

always @ (posedge Clk) 
begin
    if (rst)
    out <= 32'b0;

    else if(wr_en)
    begin
        if (DIRECTION == 1) //MSB
            out <= {data, out[31:1]};

        else //LSB
            out <= {out[30:0], data};
    end
end

endmodule