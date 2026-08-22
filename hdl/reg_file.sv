module reg_file(
  input clk,
  input [4:0] rd,
  input [63:0] rd_data,
  input [4:0] rs1,
  input [4:0] rs2,
  input w_enable,
  output [63:0] rs1_data,
  output [63:0] rs2_data
);
  logic [63:0] x [31:0];
  always_ff @(posedge clk) begin
    if(w_enable && (rd != 5'd0)) begin  
      x[rd] <= rd_data;
    end
  end

  assign rs1_data = (rs1 == 5'd0) ? 64'b0 : x[rs1];
  assign rs2_data = (rs2 == 5'd0) ? 64'b0 : x[rs2];

endmodule
