module BinCount (
    input clk,
    input reset,
    output [3:0] q
);
    reg [3:0] q_r;
    assign q = q_r;

    always @(posedge clk) begin
        if (reset) begin
            q_r <= 4'h0;
        end else begin
            q_r <= q_w;
        end
    end

    wire [3:0] q_w;
    assign q_w = (q_r == 4'hf) ? 0 : q + 1; 
endmodule