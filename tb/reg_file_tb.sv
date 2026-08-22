module reg_file_tb;
  logic clk, w_enable;
  logic [4:0] rd,rs1,rs2;
  logic [63:0] rd_data,rs1_data,rs2_data;

  always begin
    #5 clk = ~clk;
  end
  
  reg_file MainRegFile(
    .clk(clk),
    .rd(rd),
    .rs1(rs1),
    .rs2(rs2),
    .rd_data(rd_data),
    .rs1_data(rs1_data),
    .rs2_data(rs2_data),
    .w_enable(w_enable)
  );

  task WriteReg (
    input logic [4:0] Reg_Address, 
    input logic [63:0] Reg_data
  );
    @(negedge clk)
    rd = Reg_Address;
    rd_data = Reg_data;
    w_enable = 1;
    
    @(posedge clk);
    w_enable <= 0;
  endtask

  task ReadAndCheck_rs1 (
    input logic [4:0] RegAddr1,
    input logic [63:0] RegAddr1_Data,
  );
    rs1 = RegAddr1;
    #1;
    // Cant use strobe as if occurs before printing
    if (rs1_data == RegAddr1_Data) begin
      $display("[PASS] x[%d] has Expected Value : %d", RegAddr1, RegAddr1_Data);
    end
    else begin
      $display("[ERROR] x[%d] has value : %d, Expected Value : %d", RegAddr1, rs1_data, RegAddr1_Data);
    end
  endtask
  
  task ReadAndCheck_rs2 (
    input logic [4:0] RegAddr1,
    input logic [63:0] RegAddr1_Data,
  );
    rs2 = RegAddr1;
    #1;
    // Cant use strobe as if occurs before printing
    if (rs2_data == RegAddr1_Data) begin
      $display("[PASS] x[%d] has Expected Value : %d", RegAddr1, RegAddr1_Data);
    end
    else begin
      $display("[ERROR] x[%d] has value : %d, Expected Value : %d", RegAddr1, rs1_data, RegAddr1_Data);
    end
  endtask

  task ReadAndCheck_Both (
    input logic [4:0] RegAddr1,
    input logic [63:0] RegAddr1_Data,
    input logic [4:0] RegAddr2,
    input logic [63:0] RegAddr2_Data,
  );
    fork
      ReadAndCheck_rs1(RegAddr1, RegAddr1_Data);
      ReadAndCheck_rs2(RegAddr2, RegAddr2_Data);
    join
  endtask

  logic [63:0] Expected;
  initial begin
    $dumpfile("reg_file.fst");
    $dumpvars(0,reg_file_tb);
    clk = 0;

    // Write and Check Each individually
    for(int i = 1; i < 32; i++) begin
      Expected = {$urandom(), $urandom()};
      WriteReg(i, Expected);
      ReadAndCheck_Both(i, Expected, i, Expected);
    end

    // Repeated Writes to x0
    for(int i = 1; i < 10; i++) begin
      Expected = {$urandom(), $urandom()};
      WriteReg(0, Expected);
      ReadAndCheck_Both(0, 64'd0, 0, 64'd0);
    end
    #5;
    $finish;
  end
endmodule
