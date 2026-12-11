// Top Layer
// Module: Single-Cycle RISC-V
// Date: 19/7/2026
// Updated: 22/9/2026
//========================================
module single_cycle #(
  parameter WIDTH = 32
)(
  input  wire             i_clk,
  input  wire             i_reset,

  output wire [WIDTH-1:0] o_pc_debug,
  output wire             o_insn_vld,
  output wire [WIDTH-1:0] o_io_ledr,
  output wire [WIDTH-1:0] o_io_ledg,
  output wire [6:0]       o_io_hex0,
  output wire [6:0]       o_io_hex1,
  output wire [6:0]       o_io_hex2,
  output wire [6:0]       o_io_hex3,
  output wire [6:0]       o_io_hex4,
  output wire [6:0]       o_io_hex5,
  output wire [6:0]       o_io_hex6,
  output wire [6:0]       o_io_hex7,
  output wire [WIDTH-1:0] o_io_lcd,
  input  wire [WIDTH-1:0] i_io_sw
);
//=================================
// Internal Signals
  
  wire [WIDTH-1:0]  imem_addr;
  wire [WIDTH-1:0]  instr;
  
  wire [WIDTH-1:0]  memd;
  wire [WIDTH-1:0]  memd_misaligned;
  wire [WIDTH-1:0]  q_addr;
  wire [WIDTH-1:0]  q_addradd1;
  wire [WIDTH-1:0]  dmem_addr;
  wire              memwrite;
  wire [6:0]        hex_temp [0:7];
  wire [WIDTH-1:0]  load_ledr;
  wire [WIDTH-1:0]  load_ledg;
  wire [WIDTH-1:0]  load_lcd;
  wire [WIDTH-1:0]  load_hex7seg_0to3;
  wire [WIDTH-1:0]  load_hex7seg_4to7;
  wire [WIDTH-1:0]  load_switches;

//==================================

  imem instrmem (
    .addr_i(imem_addr),
    .instr_o(instr)
  );

  dmem datamem (
    .addr_i(dmem_addr),
    .clk_i(i_clk),
    .rst_i(~i_reset),
    .d_i(memd),
    .d_misaligned_i(memd_misaligned),
    .memwrite_i(memwrite),
    .q_addr_o(q_addr),
    .q_addradd1_o(q_addradd1)
  );

  singlecycle_core core (
    .clk_i(i_clk),
    .rst_i(~i_reset),
    .imem_addr_o(imem_addr),
    .instr_i(instr),
    .memd_o(memd),
    .memd_misaligned_o(memd_misaligned),
    .q_addr_i(q_addr | load_ledr | load_ledg | load_hex7seg_0to3 | load_hex7seg_4to7 | load_lcd | load_switches),
    .q_addradd1_i(q_addradd1),
    .dmem_addr_o(dmem_addr),
    .memwrite_o(memwrite)
  );
//=========================================
  assign o_pc_debug = imem_addr;
  assign o_insn_vld = ~i_reset;

  ledr redled (
    .clk_i(i_clk),
    .rst_i(~i_reset),
    .memwrite_i(memwrite),
    .addr_i(dmem_addr),
    .d_i(memd),
    .d_o(o_io_ledr),
    .load_ledr(load_ledr)
  );
  
  ledg greenled (
    .clk_i(i_clk),
    .rst_i(~i_reset),
    .memwrite_i(memwrite),
    .addr_i(dmem_addr),
    .d_i(memd),
    .d_o(o_io_ledg),
    .load_ledg(load_ledg) 
  );
   
  
  assign o_io_hex0 = hex_temp[0];
  assign o_io_hex1 = hex_temp[1];
  assign o_io_hex2 = hex_temp[2];
  assign o_io_hex3 = hex_temp[3];
  assign o_io_hex4 = hex_temp[4];
  assign o_io_hex5 = hex_temp[5];
  assign o_io_hex6 = hex_temp[6];
  assign o_io_hex7 = hex_temp[7];
  hex7seg sev_segled (
    .clk_i(i_clk),
    .rst_i(~i_reset),
    .memwrite_i(memwrite),
    .addr_i(dmem_addr),
    .d_i(memd),
    .d_o(hex_temp),
    .load_hex7seg_0to3(load_hex7seg_0to3),
    .load_hex7seg_4to7(load_hex7seg_4to7)
  );

  lcd u_lcd (
    .clk_i(i_clk),
    .rst_i(~i_reset),
    .memwrite_i(memwrite),
    .addr_i(dmem_addr),
    .d_i(memd),
    .d_o(o_io_lcd),
    .load_lcd(load_lcd)    
  );

  switches sw (
    .addr_i(dmem_addr),
    .d_i(i_io_sw),
    .load_switches(load_switches)
  );
endmodule