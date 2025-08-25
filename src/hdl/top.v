module top
{
    input wire sys_clk,
    input wire sys_rst_n,
    output reg led
};
always @(posedge sys_clk or negedge sys_rst_n) begin
    if(sys_rst_n == 1'b0)begin
        led<=1'b0;
    end
    else begin
        led<=1'b1;
    end
end


endmodule