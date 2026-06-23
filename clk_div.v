module clk_div #(parameter N=25000000) (
    input clk,
    input rst,
    output clocks_divided
);
    reg [25:0] clk_reg;
    reg out_reg;

    always @(posedge clk or negedge rst) begin
        if (rst == 0) begin
            clk_reg <= 0;
            out_reg <= 0;
        end else begin
            if (clk_reg == N-1) begin
                clk_reg <= 0;
                out_reg <= ~out_reg;
            end else begin
                clk_reg <= clk_reg + 1;
            end
        end
    end
    assign clocks_divided = out_reg;
endmodule
