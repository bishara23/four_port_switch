// Fusion Compiler Version V-2023.12-SP3 Verilog Writer
// Generated on 1/14/2026 at 17:23:15
// Library Name: switch_cg_on.dlib
// Block Name: switch_4port_synth_top
// User Label: 
// Write Command: write_verilog -hierarchy all ./stageC_out/cg_on/switch_4port_synth_top_cg_on_gate.v
module switch_port_ADDR_WIDTH4_DATA_WIDTH8 ( clk , rst_n , valid_in , 
    source_in , target_in , data_in , valid_out , source_out , target_out , 
    data_out , HFSNET_0 ) ;
input  clk ;
input  rst_n ;
input  valid_in ;
input  [3:0] source_in ;
input  [3:0] target_in ;
input  [7:0] data_in ;
output valid_out ;
output [3:0] source_out ;
output [3:0] target_out ;
output [7:0] data_out ;
input  HFSNET_0 ;

SDFFSSRX2_HVT data_out_reg_5_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( data_in[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( data_out[5] ) ) ;
SDFFSSRX2_HVT data_out_reg_4_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( data_in[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( data_out[4] ) ) ;
SDFFSSRX2_HVT data_out_reg_3_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( data_in[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( data_out[3] ) ) ;
SDFFSSRX2_HVT data_out_reg_2_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( data_in[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( data_out[2] ) ) ;
SDFFSSRX2_HVT data_out_reg_1_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( data_in[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( data_out[1] ) ) ;
SDFFSSRX2_HVT data_out_reg_0_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( data_in[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( data_out[0] ) ) ;
SDFFSSRX2_HVT data_out_reg_6_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( data_in[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( data_out[6] ) ) ;
SDFFSSRX2_HVT source_out_reg_1_ ( .RSTB ( rst_n ) , .SETB ( 1'b1 ) , 
    .D ( source_in[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( source_out[1] ) ) ;
SDFFSSRX2_HVT source_out_reg_0_ ( .RSTB ( rst_n ) , .SETB ( 1'b1 ) , 
    .D ( source_in[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( source_out[0] ) ) ;
SDFFSSRX2_HVT target_out_reg_3_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( target_in[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( target_out[3] ) ) ;
SDFFSSRX2_HVT target_out_reg_2_ ( .RSTB ( rst_n ) , .SETB ( 1'b1 ) , 
    .D ( target_in[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( target_out[2] ) ) ;
SDFFSSRX2_HVT target_out_reg_1_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( target_in[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( target_out[1] ) ) ;
SDFFSSRX2_HVT target_out_reg_0_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( target_in[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( target_out[0] ) ) ;
SDFFSSRX2_HVT valid_out_reg ( .RSTB ( rst_n ) , .SETB ( 1'b1 ) , 
    .D ( valid_in ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( valid_out ) ) ;
SDFFSSRX2_HVT source_out_reg_2_ ( .RSTB ( rst_n ) , .SETB ( 1'b1 ) , 
    .D ( source_in[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( source_out[2] ) ) ;
SDFFSSRX2_HVT data_out_reg_7_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( data_in[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( data_out[7] ) ) ;
SDFFSSRX2_HVT source_out_reg_3_ ( .RSTB ( rst_n ) , .SETB ( 1'b1 ) , 
    .D ( source_in[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( source_out[3] ) ) ;
endmodule


module switch_port_ADDR_WIDTH4_DATA_WIDTH8_2 ( clk , rst_n , valid_in , 
    source_in , target_in , data_in , valid_out , source_out , target_out , 
    data_out , HFSNET_0 ) ;
input  clk ;
input  rst_n ;
input  valid_in ;
input  [3:0] source_in ;
input  [3:0] target_in ;
input  [7:0] data_in ;
output valid_out ;
output [3:0] source_out ;
output [3:0] target_out ;
output [7:0] data_out ;
input  HFSNET_0 ;

SDFFSSRX2_HVT data_out_reg_5_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( data_in[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( data_out[5] ) ) ;
SDFFSSRX2_HVT data_out_reg_4_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( data_in[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( data_out[4] ) ) ;
SDFFSSRX2_HVT data_out_reg_3_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( data_in[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( data_out[3] ) ) ;
SDFFSSRX2_HVT data_out_reg_2_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( data_in[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( data_out[2] ) ) ;
SDFFSSRX2_HVT data_out_reg_1_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( data_in[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( data_out[1] ) ) ;
SDFFSSRX2_HVT data_out_reg_0_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( data_in[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( data_out[0] ) ) ;
SDFFSSRX2_HVT data_out_reg_6_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( data_in[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( data_out[6] ) ) ;
SDFFSSRX2_HVT source_out_reg_1_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( source_in[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( source_out[1] ) ) ;
SDFFSSRX2_HVT source_out_reg_0_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( source_in[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( source_out[0] ) ) ;
SDFFSSRX2_HVT target_out_reg_3_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( target_in[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( target_out[3] ) ) ;
SDFFSSRX2_HVT target_out_reg_2_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( target_in[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( target_out[2] ) ) ;
SDFFSSRX2_HVT target_out_reg_1_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( target_in[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( target_out[1] ) ) ;
SDFFSSRX2_HVT target_out_reg_0_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( target_in[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( target_out[0] ) ) ;
SDFFSSRX2_HVT valid_out_reg ( .RSTB ( rst_n ) , .SETB ( 1'b1 ) , 
    .D ( valid_in ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( valid_out ) ) ;
SDFFSSRX2_HVT source_out_reg_2_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( source_in[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( source_out[2] ) ) ;
SDFFSSRX2_HVT data_out_reg_7_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( data_in[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( data_out[7] ) ) ;
SDFFSSRX2_HVT source_out_reg_3_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( source_in[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( source_out[3] ) ) ;
endmodule


module switch_port_ADDR_WIDTH4_DATA_WIDTH8_1 ( clk , rst_n , valid_in , 
    source_in , target_in , data_in , valid_out , source_out , target_out , 
    data_out , HFSNET_0 , HFSNET_1 ) ;
input  clk ;
input  rst_n ;
input  valid_in ;
input  [3:0] source_in ;
input  [3:0] target_in ;
input  [7:0] data_in ;
output valid_out ;
output [3:0] source_out ;
output [3:0] target_out ;
output [7:0] data_out ;
input  HFSNET_0 ;
input  HFSNET_1 ;

SDFFSSRX2_HVT data_out_reg_5_ ( .RSTB ( HFSNET_1 ) , .SETB ( 1'b1 ) , 
    .D ( data_in[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( data_out[5] ) ) ;
SDFFSSRX2_HVT data_out_reg_4_ ( .RSTB ( HFSNET_1 ) , .SETB ( 1'b1 ) , 
    .D ( data_in[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( data_out[4] ) ) ;
SDFFSSRX2_HVT data_out_reg_3_ ( .RSTB ( HFSNET_1 ) , .SETB ( 1'b1 ) , 
    .D ( data_in[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( data_out[3] ) ) ;
SDFFSSRX2_HVT data_out_reg_2_ ( .RSTB ( HFSNET_1 ) , .SETB ( 1'b1 ) , 
    .D ( data_in[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( data_out[2] ) ) ;
SDFFSSRX2_HVT data_out_reg_1_ ( .RSTB ( HFSNET_1 ) , .SETB ( 1'b1 ) , 
    .D ( data_in[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( data_out[1] ) ) ;
SDFFSSRX2_HVT data_out_reg_0_ ( .RSTB ( rst_n ) , .SETB ( 1'b1 ) , 
    .D ( data_in[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( data_out[0] ) ) ;
SDFFSSRX2_HVT data_out_reg_6_ ( .RSTB ( HFSNET_1 ) , .SETB ( 1'b1 ) , 
    .D ( data_in[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( data_out[6] ) ) ;
SDFFSSRX2_HVT source_out_reg_1_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( source_in[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( source_out[1] ) ) ;
SDFFSSRX2_HVT source_out_reg_0_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( source_in[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( source_out[0] ) ) ;
SDFFSSRX2_HVT target_out_reg_3_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( target_in[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( target_out[3] ) ) ;
SDFFSSRX2_HVT target_out_reg_2_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( target_in[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( target_out[2] ) ) ;
SDFFSSRX2_HVT target_out_reg_1_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( target_in[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( target_out[1] ) ) ;
SDFFSSRX2_HVT target_out_reg_0_ ( .RSTB ( HFSNET_1 ) , .SETB ( 1'b1 ) , 
    .D ( target_in[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( target_out[0] ) ) ;
SDFFSSRX2_HVT valid_out_reg ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( valid_in ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( valid_out ) ) ;
SDFFSSRX2_HVT source_out_reg_2_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( source_in[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( source_out[2] ) ) ;
SDFFSSRX2_HVT data_out_reg_7_ ( .RSTB ( HFSNET_1 ) , .SETB ( 1'b1 ) , 
    .D ( data_in[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( data_out[7] ) ) ;
SDFFSSRX2_HVT source_out_reg_3_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( source_in[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( source_out[3] ) ) ;
endmodule


module switch_port_ADDR_WIDTH4_DATA_WIDTH8_0 ( clk , rst_n , valid_in , 
    source_in , target_in , data_in , valid_out , source_out , target_out , 
    data_out , HFSNET_0 ) ;
input  clk ;
input  rst_n ;
input  valid_in ;
input  [3:0] source_in ;
input  [3:0] target_in ;
input  [7:0] data_in ;
output valid_out ;
output [3:0] source_out ;
output [3:0] target_out ;
output [7:0] data_out ;
input  HFSNET_0 ;

SDFFSSRX2_HVT data_out_reg_5_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( data_in[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( data_out[5] ) ) ;
SDFFSSRX2_HVT data_out_reg_4_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( data_in[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( data_out[4] ) ) ;
SDFFSSRX2_HVT data_out_reg_3_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( data_in[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( data_out[3] ) ) ;
SDFFSSRX2_HVT data_out_reg_2_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( data_in[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( data_out[2] ) ) ;
SDFFSSRX2_HVT data_out_reg_1_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( data_in[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( data_out[1] ) ) ;
SDFFSSRX2_HVT data_out_reg_0_ ( .RSTB ( rst_n ) , .SETB ( 1'b1 ) , 
    .D ( data_in[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( data_out[0] ) ) ;
SDFFSSRX2_HVT data_out_reg_6_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( data_in[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( data_out[6] ) ) ;
SDFFSSRX2_HVT source_out_reg_1_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( source_in[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( source_out[1] ) ) ;
SDFFSSRX2_HVT source_out_reg_0_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( source_in[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( source_out[0] ) ) ;
SDFFSSRX2_HVT target_out_reg_3_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( target_in[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( target_out[3] ) ) ;
SDFFSSRX2_HVT target_out_reg_2_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( target_in[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( target_out[2] ) ) ;
SDFFSSRX2_HVT target_out_reg_1_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( target_in[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( target_out[1] ) ) ;
SDFFSSRX2_HVT target_out_reg_0_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( target_in[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( target_out[0] ) ) ;
SDFFSSRX2_HVT valid_out_reg ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( valid_in ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( valid_out ) ) ;
SDFFSSRX2_HVT source_out_reg_2_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( source_in[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( source_out[2] ) ) ;
SDFFSSRX2_HVT data_out_reg_7_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( data_in[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( data_out[7] ) ) ;
SDFFSSRX2_HVT source_out_reg_3_ ( .RSTB ( HFSNET_0 ) , .SETB ( 1'b1 ) , 
    .D ( source_in[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , .CLK ( clk ) , 
    .Q ( source_out[3] ) ) ;
endmodule


module packet_parser_NUM_PORTS4_ADDR_WIDTH4 ( source_in , target_in , 
    target_eff , drop ) ;
input  [3:0] source_in ;
input  [3:0] target_in ;
output [3:0] target_eff ;
output drop ;

INVX0_HVT phfnr_buf_1029 ( .A ( source_in[3] ) , .Y ( phfnn_522 ) ) ;
OA21X1_HVT ctmi_309 ( .A1 ( phfnn_523 ) , .A2 ( ctmn_311 ) , 
    .A3 ( target_in[2] ) , .Y ( target_eff[2] ) ) ;
OA21X1_HVT ctmi_312 ( .A1 ( ctmn_312 ) , .A2 ( phfnn_524 ) , 
    .A3 ( target_in[1] ) , .Y ( target_eff[1] ) ) ;
OA221X1_HVT ctmi_315 ( .A1 ( ctmn_312 ) , .A2 ( phfnn_528 ) , 
    .A3 ( ctmn_312 ) , .A4 ( source_in[1] ) , .A5 ( target_in[0] ) , 
    .Y ( target_eff[0] ) ) ;
INVX0_HVT phfnr_buf_1030 ( .A ( source_in[2] ) , .Y ( phfnn_523 ) ) ;
INVX0_HVT phfnr_buf_1031 ( .A ( source_in[1] ) , .Y ( phfnn_524 ) ) ;
OA222X1_HVT ctmTdsLR_1_1082 ( .A1 ( target_in[3] ) , .A2 ( target_in[2] ) , 
    .A3 ( target_in[3] ) , .A4 ( target_in[1] ) , .A5 ( target_in[2] ) , 
    .A6 ( target_in[1] ) , .Y ( tmp_net538 ) ) ;
INVX0_HVT phfnr_buf_1033 ( .A ( target_in[0] ) , .Y ( phfnn_526 ) ) ;
AO21X1_HVT ctmi_313 ( .A1 ( source_in[2] ) , .A2 ( phfnn_528 ) , 
    .A3 ( ctmn_311 ) , .Y ( ctmn_312 ) ) ;
INVX0_HVT phfnr_buf_1034 ( .A ( ctmn_299 ) , .Y ( phfnn_527 ) ) ;
INVX0_HVT phfnr_buf_1035 ( .A ( phfnn_255 ) , .Y ( phfnn_528 ) ) ;
NAND2X0_RVT ctmTdsLR_1_1063 ( .A1 ( phfnn_254 ) , .A2 ( source_in[3] ) , 
    .Y ( tmp_net531 ) ) ;
OR3X1_HVT ctmi_298 ( .A1 ( target_in[2] ) , .A2 ( target_in[1] ) , 
    .A3 ( target_in[3] ) , .Y ( ctmn_299 ) ) ;
AND2X1_HVT ctmTdsLR_2_1064 ( .A1 ( target_in[3] ) , .A2 ( tmp_net531 ) , 
    .Y ( target_eff[3] ) ) ;
AO221X1_HVT ctmi_301 ( .A1 ( target_in[3] ) , .A2 ( source_in[3] ) , 
    .A3 ( source_in[0] ) , .A4 ( target_in[0] ) , .A5 ( ctmn_305 ) , 
    .Y ( ctmn_306 ) ) ;
AO222X1_HVT ctmi_302 ( .A1 ( target_in[2] ) , .A2 ( source_in[2] ) , 
    .A3 ( phfnn_527 ) , .A4 ( phfnn_526 ) , .A5 ( target_in[1] ) , 
    .A6 ( source_in[1] ) , .Y ( ctmn_305 ) ) ;
AOI21X1_HVT ctmTdsLR_2_1083 ( .A1 ( target_in[0] ) , .A2 ( ctmn_299 ) , 
    .A3 ( tmp_net538 ) , .Y ( phfnn_255 ) ) ;
OAI221X1_HVT ctmi_717 ( .A1 ( drop ) , .A2 ( phfnn_522 ) , .A3 ( drop ) , 
    .A4 ( phfnn_528 ) , .A5 ( phfnn_254 ) , .Y ( ctmn_311 ) ) ;
NAND4X0_HVT ctmi_828 ( .A1 ( target_in[2] ) , .A2 ( target_in[1] ) , 
    .A3 ( target_in[3] ) , .A4 ( target_in[0] ) , .Y ( phfnn_254 ) ) ;
AND2X1_HVT ctmi_364 ( .A1 ( phfnn_255 ) , .A2 ( ctmn_306 ) , .Y ( drop ) ) ;
endmodule


module packet_parser_NUM_PORTS4_ADDR_WIDTH4_2 ( source_in , target_in , 
    target_eff , drop , HFSNET_0 ) ;
input  [3:0] source_in ;
input  [3:0] target_in ;
output [3:0] target_eff ;
output drop ;
input  HFSNET_0 ;

INVX0_HVT phfnr_buf_1022 ( .A ( source_in[3] ) , .Y ( phfnn_515 ) ) ;
OA21X1_HVT ctmi_309 ( .A1 ( phfnn_516 ) , .A2 ( ctmn_311 ) , 
    .A3 ( target_in[2] ) , .Y ( target_eff[2] ) ) ;
OA21X1_HVT ctmi_312 ( .A1 ( ctmn_312 ) , .A2 ( phfnn_517 ) , 
    .A3 ( target_in[1] ) , .Y ( target_eff[1] ) ) ;
OA221X1_HVT ctmi_315 ( .A1 ( ctmn_312 ) , .A2 ( phfnn_521 ) , 
    .A3 ( ctmn_312 ) , .A4 ( source_in[1] ) , .A5 ( target_in[0] ) , 
    .Y ( target_eff[0] ) ) ;
INVX0_HVT phfnr_buf_1023 ( .A ( source_in[2] ) , .Y ( phfnn_516 ) ) ;
INVX0_HVT phfnr_buf_1024 ( .A ( source_in[1] ) , .Y ( phfnn_517 ) ) ;
OA222X1_HVT ctmTdsLR_1_1084 ( .A1 ( target_in[3] ) , .A2 ( target_in[2] ) , 
    .A3 ( target_in[3] ) , .A4 ( target_in[1] ) , .A5 ( target_in[2] ) , 
    .A6 ( target_in[1] ) , .Y ( tmp_net539 ) ) ;
NAND2X0_RVT ctmTdsLR_1_1065 ( .A1 ( phfnn_247 ) , .A2 ( source_in[3] ) , 
    .Y ( tmp_net532 ) ) ;
AO21X1_HVT ctmi_313 ( .A1 ( source_in[2] ) , .A2 ( phfnn_521 ) , 
    .A3 ( ctmn_311 ) , .Y ( ctmn_312 ) ) ;
INVX0_HVT phfnr_buf_1027 ( .A ( ctmn_299 ) , .Y ( phfnn_520 ) ) ;
INVX0_HVT phfnr_buf_1028 ( .A ( phfnn_248 ) , .Y ( phfnn_521 ) ) ;
AND2X1_HVT ctmTdsLR_2_1066 ( .A1 ( target_in[3] ) , .A2 ( tmp_net532 ) , 
    .Y ( target_eff[3] ) ) ;
OR3X1_HVT ctmi_298 ( .A1 ( target_in[2] ) , .A2 ( target_in[1] ) , 
    .A3 ( target_in[3] ) , .Y ( ctmn_299 ) ) ;
AOI21X1_HVT ctmTdsLR_2_1085 ( .A1 ( target_in[0] ) , .A2 ( ctmn_299 ) , 
    .A3 ( tmp_net539 ) , .Y ( phfnn_248 ) ) ;
AO221X1_HVT ctmi_301 ( .A1 ( target_in[3] ) , .A2 ( source_in[3] ) , 
    .A3 ( source_in[0] ) , .A4 ( target_in[0] ) , .A5 ( ctmn_305 ) , 
    .Y ( ctmn_306 ) ) ;
AO222X1_HVT ctmi_302 ( .A1 ( target_in[2] ) , .A2 ( source_in[2] ) , 
    .A3 ( phfnn_520 ) , .A4 ( HFSNET_0 ) , .A5 ( target_in[1] ) , 
    .A6 ( source_in[1] ) , .Y ( ctmn_305 ) ) ;
OAI221X1_HVT ctmi_716 ( .A1 ( drop ) , .A2 ( phfnn_515 ) , .A3 ( drop ) , 
    .A4 ( phfnn_521 ) , .A5 ( phfnn_247 ) , .Y ( ctmn_311 ) ) ;
NAND4X0_HVT ctmi_813 ( .A1 ( target_in[2] ) , .A2 ( target_in[1] ) , 
    .A3 ( target_in[3] ) , .A4 ( target_in[0] ) , .Y ( phfnn_247 ) ) ;
AND2X1_HVT ctmi_355 ( .A1 ( phfnn_248 ) , .A2 ( ctmn_306 ) , .Y ( drop ) ) ;
endmodule


module packet_parser_NUM_PORTS4_ADDR_WIDTH4_1 ( source_in , target_in , 
    target_eff , drop ) ;
input  [3:0] source_in ;
input  [3:0] target_in ;
output [3:0] target_eff ;
output drop ;

INVX0_HVT phfnr_buf_1015 ( .A ( source_in[3] ) , .Y ( phfnn_508 ) ) ;
OA21X1_HVT ctmi_309 ( .A1 ( phfnn_509 ) , .A2 ( ctmn_311 ) , 
    .A3 ( target_in[2] ) , .Y ( target_eff[2] ) ) ;
OA21X1_HVT ctmi_312 ( .A1 ( ctmn_312 ) , .A2 ( phfnn_510 ) , 
    .A3 ( target_in[1] ) , .Y ( target_eff[1] ) ) ;
OA221X1_HVT ctmi_315 ( .A1 ( ctmn_312 ) , .A2 ( phfnn_514 ) , 
    .A3 ( ctmn_312 ) , .A4 ( source_in[1] ) , .A5 ( target_in[0] ) , 
    .Y ( target_eff[0] ) ) ;
INVX0_HVT phfnr_buf_1016 ( .A ( source_in[2] ) , .Y ( phfnn_509 ) ) ;
INVX0_HVT phfnr_buf_1017 ( .A ( source_in[1] ) , .Y ( phfnn_510 ) ) ;
AOI222X1_HVT ctmTdsLR_1_1079 ( .A1 ( target_in[3] ) , .A2 ( ctmn_298 ) , 
    .A3 ( target_in[1] ) , .A4 ( target_in[2] ) , .A5 ( target_in[0] ) , 
    .A6 ( ctmn_299 ) , .Y ( phfnn_241 ) ) ;
INVX0_HVT phfnr_buf_1019 ( .A ( target_in[0] ) , .Y ( phfnn_512 ) ) ;
AO21X1_HVT ctmi_313 ( .A1 ( source_in[2] ) , .A2 ( phfnn_514 ) , 
    .A3 ( ctmn_311 ) , .Y ( ctmn_312 ) ) ;
INVX0_HVT phfnr_buf_1020 ( .A ( ctmn_299 ) , .Y ( phfnn_513 ) ) ;
INVX0_HVT phfnr_buf_1021 ( .A ( phfnn_241 ) , .Y ( phfnn_514 ) ) ;
NAND2X0_RVT ctmTdsLR_1_1059 ( .A1 ( phfnn_240 ) , .A2 ( source_in[3] ) , 
    .Y ( tmp_net529 ) ) ;
OR2X1_HVT ctmi_297 ( .A1 ( target_in[1] ) , .A2 ( target_in[2] ) , 
    .Y ( ctmn_298 ) ) ;
OR3X1_HVT ctmi_298 ( .A1 ( target_in[2] ) , .A2 ( target_in[1] ) , 
    .A3 ( target_in[3] ) , .Y ( ctmn_299 ) ) ;
AND2X1_HVT ctmTdsLR_2_1060 ( .A1 ( target_in[3] ) , .A2 ( tmp_net529 ) , 
    .Y ( target_eff[3] ) ) ;
AO221X1_HVT ctmi_301 ( .A1 ( target_in[3] ) , .A2 ( source_in[3] ) , 
    .A3 ( source_in[0] ) , .A4 ( target_in[0] ) , .A5 ( ctmn_305 ) , 
    .Y ( ctmn_306 ) ) ;
AO222X1_HVT ctmi_302 ( .A1 ( target_in[2] ) , .A2 ( source_in[2] ) , 
    .A3 ( phfnn_513 ) , .A4 ( phfnn_512 ) , .A5 ( target_in[1] ) , 
    .A6 ( source_in[1] ) , .Y ( ctmn_305 ) ) ;
OAI221X1_HVT ctmi_715 ( .A1 ( drop ) , .A2 ( phfnn_508 ) , .A3 ( drop ) , 
    .A4 ( phfnn_514 ) , .A5 ( phfnn_240 ) , .Y ( ctmn_311 ) ) ;
NAND4X0_HVT ctmi_818 ( .A1 ( target_in[2] ) , .A2 ( target_in[1] ) , 
    .A3 ( target_in[3] ) , .A4 ( target_in[0] ) , .Y ( phfnn_240 ) ) ;
AND2X1_HVT ctmi_358 ( .A1 ( phfnn_241 ) , .A2 ( ctmn_306 ) , .Y ( drop ) ) ;
endmodule


module packet_parser_NUM_PORTS4_ADDR_WIDTH4_0 ( source_in , target_in , 
    target_eff , drop ) ;
input  [3:0] source_in ;
input  [3:0] target_in ;
output [3:0] target_eff ;
output drop ;

INVX0_HVT phfnr_buf_1008 ( .A ( source_in[3] ) , .Y ( phfnn_501 ) ) ;
OA21X1_HVT ctmi_309 ( .A1 ( phfnn_502 ) , .A2 ( ctmn_311 ) , 
    .A3 ( target_in[2] ) , .Y ( target_eff[2] ) ) ;
OA21X1_HVT ctmi_312 ( .A1 ( ctmn_312 ) , .A2 ( phfnn_503 ) , 
    .A3 ( target_in[1] ) , .Y ( target_eff[1] ) ) ;
OA221X1_HVT ctmi_315 ( .A1 ( ctmn_312 ) , .A2 ( phfnn_507 ) , 
    .A3 ( ctmn_312 ) , .A4 ( source_in[1] ) , .A5 ( target_in[0] ) , 
    .Y ( target_eff[0] ) ) ;
INVX0_HVT phfnr_buf_1009 ( .A ( source_in[2] ) , .Y ( phfnn_502 ) ) ;
INVX0_HVT phfnr_buf_1010 ( .A ( source_in[1] ) , .Y ( phfnn_503 ) ) ;
OA222X1_HVT ctmTdsLR_1_1080 ( .A1 ( target_in[3] ) , .A2 ( target_in[2] ) , 
    .A3 ( target_in[3] ) , .A4 ( target_in[1] ) , .A5 ( target_in[2] ) , 
    .A6 ( target_in[1] ) , .Y ( tmp_net537 ) ) ;
INVX0_HVT phfnr_buf_1012 ( .A ( target_in[0] ) , .Y ( phfnn_505 ) ) ;
AO21X1_HVT ctmi_313 ( .A1 ( source_in[2] ) , .A2 ( phfnn_507 ) , 
    .A3 ( ctmn_311 ) , .Y ( ctmn_312 ) ) ;
INVX0_HVT phfnr_buf_1013 ( .A ( ctmn_299 ) , .Y ( phfnn_506 ) ) ;
INVX0_HVT phfnr_buf_1014 ( .A ( phfnn_234 ) , .Y ( phfnn_507 ) ) ;
NAND2X0_RVT ctmTdsLR_1_1061 ( .A1 ( phfnn_233 ) , .A2 ( source_in[3] ) , 
    .Y ( tmp_net530 ) ) ;
OR3X1_HVT ctmi_298 ( .A1 ( target_in[2] ) , .A2 ( target_in[1] ) , 
    .A3 ( target_in[3] ) , .Y ( ctmn_299 ) ) ;
AND2X1_HVT ctmTdsLR_2_1062 ( .A1 ( target_in[3] ) , .A2 ( tmp_net530 ) , 
    .Y ( target_eff[3] ) ) ;
AO221X1_HVT ctmi_301 ( .A1 ( target_in[3] ) , .A2 ( source_in[3] ) , 
    .A3 ( source_in[0] ) , .A4 ( target_in[0] ) , .A5 ( ctmn_305 ) , 
    .Y ( ctmn_306 ) ) ;
AO222X1_HVT ctmi_302 ( .A1 ( target_in[2] ) , .A2 ( source_in[2] ) , 
    .A3 ( phfnn_506 ) , .A4 ( phfnn_505 ) , .A5 ( target_in[1] ) , 
    .A6 ( source_in[1] ) , .Y ( ctmn_305 ) ) ;
AOI21X1_HVT ctmTdsLR_2_1081 ( .A1 ( target_in[0] ) , .A2 ( ctmn_299 ) , 
    .A3 ( tmp_net537 ) , .Y ( phfnn_234 ) ) ;
OAI221X1_HVT ctmi_714 ( .A1 ( drop ) , .A2 ( phfnn_501 ) , .A3 ( drop ) , 
    .A4 ( phfnn_507 ) , .A5 ( phfnn_233 ) , .Y ( ctmn_311 ) ) ;
NAND4X0_HVT ctmi_823 ( .A1 ( target_in[2] ) , .A2 ( target_in[1] ) , 
    .A3 ( target_in[3] ) , .A4 ( target_in[0] ) , .Y ( phfnn_233 ) ) ;
AND2X1_HVT ctmi_361 ( .A1 ( phfnn_234 ) , .A2 ( ctmn_306 ) , .Y ( drop ) ) ;
endmodule


module fifo_sync_WIDTH16_DEPTH16 ( clk , rst_n , wr_en , din , rd_en , dout , 
    full , empty , HFSNET_1 , HFSNET_2 ) ;
input  clk ;
input  rst_n ;
input  wr_en ;
input  [15:0] din ;
input  rd_en ;
output [15:0] dout ;
output full ;
output empty ;
input  HFSNET_1 ;
input  HFSNET_2 ;

wire [15:0] mem_0_ ;
wire [15:0] mem_1_ ;
wire [15:0] mem_2_ ;
wire [15:0] mem_3_ ;
wire [15:0] mem_4_ ;
wire [15:0] mem_5_ ;
wire [15:0] mem_6_ ;
wire [15:0] mem_7_ ;
wire [15:0] mem_8_ ;
wire [15:0] mem_9_ ;
wire [15:0] mem_10_ ;
wire [15:0] mem_11_ ;
wire [15:0] mem_12_ ;
wire [15:0] mem_13_ ;
wire [15:0] mem_14_ ;
wire [15:0] mem_15_ ;
wire [3:0] wr_ptr ;
wire [3:0] rd_ptr ;
wire [4:0] count ;

AO22X1_HVT ctmi_1628 ( .A1 ( mem_10_[1] ) , .A2 ( ctmn_1251 ) , 
    .A3 ( mem_13_[1] ) , .A4 ( ctmn_1252 ) , .Y ( ctmn_1283 ) ) ;
SDFFX1_HVT mem_reg_0__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[13] ) ) ;
SDFFX1_HVT mem_reg_0__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[12] ) ) ;
SDFFX1_HVT mem_reg_0__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[11] ) ) ;
SDFFX1_HVT mem_reg_0__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[10] ) ) ;
SDFFX1_HVT mem_reg_0__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[9] ) ) ;
SDFFX1_HVT mem_reg_0__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[8] ) ) ;
SDFFX1_HVT mem_reg_0__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[7] ) ) ;
SDFFX1_HVT mem_reg_0__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[6] ) ) ;
SDFFX1_HVT mem_reg_0__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[5] ) ) ;
SDFFX1_HVT mem_reg_0__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[4] ) ) ;
SDFFX1_HVT mem_reg_0__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[3] ) ) ;
SDFFX1_HVT mem_reg_0__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[2] ) ) ;
SDFFX1_HVT mem_reg_0__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[1] ) ) ;
SDFFX1_HVT mem_reg_0__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[0] ) ) ;
SDFFX1_HVT mem_reg_1__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[15] ) ) ;
SDFFX1_HVT mem_reg_1__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[14] ) ) ;
SDFFX1_HVT mem_reg_1__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[13] ) ) ;
SDFFX1_HVT mem_reg_1__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[12] ) ) ;
SDFFX1_HVT mem_reg_1__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[11] ) ) ;
SDFFX1_HVT mem_reg_1__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[10] ) ) ;
SDFFX1_HVT mem_reg_1__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[9] ) ) ;
SDFFX1_HVT mem_reg_1__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[8] ) ) ;
SDFFX1_HVT mem_reg_1__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[7] ) ) ;
SDFFX1_HVT mem_reg_1__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[6] ) ) ;
SDFFX1_HVT mem_reg_1__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[5] ) ) ;
SDFFX1_HVT mem_reg_1__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[4] ) ) ;
SDFFX1_HVT mem_reg_1__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[3] ) ) ;
SDFFX1_HVT mem_reg_1__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[2] ) ) ;
SDFFX1_HVT mem_reg_1__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[1] ) ) ;
SDFFX1_HVT mem_reg_1__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[0] ) ) ;
SDFFX1_HVT mem_reg_2__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[15] ) ) ;
SDFFX1_HVT mem_reg_2__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[14] ) ) ;
SDFFX1_HVT mem_reg_2__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[13] ) ) ;
SDFFX1_HVT mem_reg_2__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[12] ) ) ;
SDFFX1_HVT mem_reg_2__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[11] ) ) ;
SDFFX1_HVT mem_reg_2__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[10] ) ) ;
SDFFX1_HVT mem_reg_2__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[9] ) ) ;
SDFFX1_HVT mem_reg_2__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[8] ) ) ;
SDFFX1_HVT mem_reg_2__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[7] ) ) ;
SDFFX1_HVT mem_reg_2__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[6] ) ) ;
SDFFX1_HVT mem_reg_2__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[5] ) ) ;
SDFFX1_HVT mem_reg_2__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[4] ) ) ;
SDFFX1_HVT mem_reg_2__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[3] ) ) ;
SDFFX1_HVT mem_reg_2__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[2] ) ) ;
SDFFX1_HVT mem_reg_2__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[1] ) ) ;
SDFFX1_HVT mem_reg_2__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[0] ) ) ;
SDFFX1_HVT mem_reg_3__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[15] ) ) ;
SDFFX1_HVT mem_reg_3__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[14] ) ) ;
SDFFX1_HVT mem_reg_3__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[13] ) ) ;
SDFFX1_HVT mem_reg_3__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[12] ) ) ;
SDFFX1_HVT mem_reg_3__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[11] ) ) ;
SDFFX1_HVT mem_reg_3__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[10] ) ) ;
SDFFX1_HVT mem_reg_3__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[9] ) ) ;
SDFFX1_HVT mem_reg_3__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[8] ) ) ;
SDFFX1_HVT mem_reg_3__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[7] ) ) ;
SDFFX1_HVT mem_reg_3__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[6] ) ) ;
SDFFX1_HVT mem_reg_3__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[5] ) ) ;
SDFFX1_HVT mem_reg_3__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[4] ) ) ;
SDFFX1_HVT mem_reg_3__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[3] ) ) ;
SDFFX1_HVT mem_reg_3__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[2] ) ) ;
SDFFX1_HVT mem_reg_3__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[1] ) ) ;
SDFFX1_HVT mem_reg_3__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[0] ) ) ;
SDFFX1_HVT mem_reg_4__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[15] ) ) ;
SDFFX1_HVT mem_reg_4__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[14] ) ) ;
SDFFX1_HVT mem_reg_4__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[13] ) ) ;
SDFFX1_HVT mem_reg_4__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[12] ) ) ;
SDFFX1_HVT mem_reg_4__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[11] ) ) ;
SDFFX1_HVT mem_reg_4__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[10] ) ) ;
SDFFX1_HVT mem_reg_4__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[9] ) ) ;
SDFFX1_HVT mem_reg_4__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[8] ) ) ;
SDFFX1_HVT mem_reg_4__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[7] ) ) ;
SDFFX1_HVT mem_reg_4__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[6] ) ) ;
SDFFX1_HVT mem_reg_4__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[5] ) ) ;
SDFFX1_HVT mem_reg_4__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[4] ) ) ;
SDFFX1_HVT mem_reg_4__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[3] ) ) ;
SDFFX1_HVT mem_reg_4__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[2] ) ) ;
SDFFX1_HVT mem_reg_4__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[1] ) ) ;
SDFFX1_HVT mem_reg_4__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[0] ) ) ;
SDFFX1_HVT mem_reg_5__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[15] ) ) ;
SDFFX1_HVT mem_reg_5__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[14] ) ) ;
SDFFX1_HVT mem_reg_5__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[13] ) ) ;
SDFFX1_HVT mem_reg_5__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[12] ) ) ;
SDFFX1_HVT mem_reg_5__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[11] ) ) ;
SDFFX1_HVT mem_reg_5__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[10] ) ) ;
SDFFX1_HVT mem_reg_5__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[9] ) ) ;
SDFFX1_HVT mem_reg_5__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[8] ) ) ;
SDFFX1_HVT mem_reg_5__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[7] ) ) ;
SDFFX1_HVT mem_reg_5__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[6] ) ) ;
SDFFX1_HVT mem_reg_5__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[5] ) ) ;
SDFFX1_HVT mem_reg_5__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[4] ) ) ;
SDFFX1_HVT mem_reg_5__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[3] ) ) ;
SDFFX1_HVT mem_reg_5__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[2] ) ) ;
SDFFX1_HVT mem_reg_5__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[1] ) ) ;
SDFFX1_HVT mem_reg_5__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[0] ) ) ;
SDFFX1_HVT mem_reg_6__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[15] ) ) ;
SDFFX1_HVT mem_reg_6__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[14] ) ) ;
SDFFX1_HVT mem_reg_6__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[13] ) ) ;
SDFFX1_HVT mem_reg_6__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[12] ) ) ;
SDFFX1_HVT mem_reg_6__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[11] ) ) ;
SDFFX1_HVT mem_reg_6__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[10] ) ) ;
SDFFX1_HVT mem_reg_6__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[9] ) ) ;
SDFFX1_HVT mem_reg_6__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[8] ) ) ;
SDFFX1_HVT mem_reg_6__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[7] ) ) ;
SDFFX1_HVT mem_reg_6__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[6] ) ) ;
SDFFX1_HVT mem_reg_6__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[5] ) ) ;
SDFFX1_HVT mem_reg_6__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[4] ) ) ;
SDFFX1_HVT mem_reg_6__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[3] ) ) ;
SDFFX1_HVT mem_reg_6__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[2] ) ) ;
SDFFX1_HVT mem_reg_6__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[1] ) ) ;
SDFFX1_HVT mem_reg_6__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[0] ) ) ;
SDFFX1_HVT mem_reg_7__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[15] ) ) ;
SDFFX1_HVT mem_reg_7__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[14] ) ) ;
SDFFX1_HVT mem_reg_7__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[13] ) ) ;
SDFFX1_HVT mem_reg_7__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[12] ) ) ;
SDFFX1_HVT mem_reg_7__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[11] ) ) ;
SDFFX1_HVT mem_reg_7__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[10] ) ) ;
SDFFX1_HVT mem_reg_7__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[9] ) ) ;
SDFFX1_HVT mem_reg_7__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[8] ) ) ;
SDFFX1_HVT mem_reg_7__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[7] ) ) ;
SDFFX1_HVT mem_reg_7__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[6] ) ) ;
SDFFX1_HVT mem_reg_7__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[5] ) ) ;
SDFFX1_HVT mem_reg_7__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[4] ) ) ;
SDFFX1_HVT mem_reg_7__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[3] ) ) ;
SDFFX1_HVT mem_reg_7__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[2] ) ) ;
SDFFX1_HVT mem_reg_7__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[1] ) ) ;
SDFFX1_HVT mem_reg_7__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[0] ) ) ;
SDFFX1_HVT mem_reg_8__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[15] ) ) ;
SDFFX1_HVT mem_reg_8__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[14] ) ) ;
SDFFX1_HVT mem_reg_8__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[13] ) ) ;
SDFFX1_HVT mem_reg_8__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[12] ) ) ;
SDFFX1_HVT mem_reg_8__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[11] ) ) ;
SDFFX1_HVT mem_reg_8__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[10] ) ) ;
SDFFX1_HVT mem_reg_8__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[9] ) ) ;
SDFFX1_HVT mem_reg_8__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[8] ) ) ;
SDFFX1_HVT mem_reg_8__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[7] ) ) ;
SDFFX1_HVT mem_reg_8__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[6] ) ) ;
SDFFX1_HVT mem_reg_8__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[5] ) ) ;
SDFFX1_HVT mem_reg_8__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[4] ) ) ;
SDFFX1_HVT mem_reg_8__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[3] ) ) ;
SDFFX1_HVT mem_reg_8__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[2] ) ) ;
SDFFX1_HVT mem_reg_8__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[1] ) ) ;
SDFFX1_HVT mem_reg_8__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[0] ) ) ;
SDFFX1_HVT mem_reg_9__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[15] ) ) ;
SDFFX1_HVT mem_reg_9__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[14] ) ) ;
SDFFX1_HVT mem_reg_9__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[13] ) ) ;
SDFFX1_HVT mem_reg_9__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[12] ) ) ;
SDFFX1_HVT mem_reg_9__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[11] ) ) ;
SDFFX1_HVT mem_reg_9__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[10] ) ) ;
SDFFX1_HVT mem_reg_9__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[9] ) ) ;
SDFFX1_HVT mem_reg_9__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[8] ) ) ;
SDFFX1_HVT mem_reg_9__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[7] ) ) ;
SDFFX1_HVT mem_reg_9__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[6] ) ) ;
SDFFX1_HVT mem_reg_9__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[5] ) ) ;
SDFFX1_HVT mem_reg_9__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[4] ) ) ;
SDFFX1_HVT mem_reg_9__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[3] ) ) ;
SDFFX1_HVT mem_reg_9__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[2] ) ) ;
SDFFX1_HVT mem_reg_9__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[1] ) ) ;
SDFFX1_HVT mem_reg_9__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[0] ) ) ;
SDFFX1_HVT mem_reg_10__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[15] ) ) ;
SDFFX1_HVT mem_reg_10__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[14] ) ) ;
SDFFX1_HVT mem_reg_10__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[13] ) ) ;
SDFFX1_HVT mem_reg_10__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[12] ) ) ;
SDFFX1_HVT mem_reg_10__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[11] ) ) ;
SDFFX1_HVT mem_reg_10__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[10] ) ) ;
SDFFX1_HVT mem_reg_10__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[9] ) ) ;
SDFFX1_HVT mem_reg_10__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[8] ) ) ;
SDFFX1_HVT mem_reg_10__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[7] ) ) ;
SDFFX1_HVT mem_reg_10__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[6] ) ) ;
SDFFX1_HVT mem_reg_10__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[5] ) ) ;
SDFFX1_HVT mem_reg_10__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[4] ) ) ;
SDFFX1_HVT mem_reg_10__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[3] ) ) ;
SDFFX1_HVT mem_reg_10__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[2] ) ) ;
SDFFX1_HVT mem_reg_10__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[1] ) ) ;
SDFFX1_HVT mem_reg_10__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[0] ) ) ;
SDFFX1_HVT mem_reg_11__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[15] ) ) ;
SDFFX1_HVT mem_reg_11__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[14] ) ) ;
SDFFX1_HVT mem_reg_11__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[13] ) ) ;
SDFFX1_HVT mem_reg_11__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[12] ) ) ;
SDFFX1_HVT mem_reg_11__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[11] ) ) ;
SDFFX1_HVT mem_reg_11__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[10] ) ) ;
SDFFX1_HVT mem_reg_11__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[9] ) ) ;
SDFFX1_HVT mem_reg_11__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[8] ) ) ;
SDFFX1_HVT mem_reg_11__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[7] ) ) ;
SDFFX1_HVT mem_reg_11__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[6] ) ) ;
SDFFX1_HVT mem_reg_11__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[5] ) ) ;
SDFFX1_HVT mem_reg_11__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[4] ) ) ;
SDFFX1_HVT mem_reg_11__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[3] ) ) ;
SDFFX1_HVT mem_reg_11__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[2] ) ) ;
SDFFX1_HVT mem_reg_11__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[1] ) ) ;
SDFFX1_HVT mem_reg_11__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[0] ) ) ;
SDFFX1_HVT mem_reg_12__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[15] ) ) ;
SDFFX1_HVT mem_reg_12__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[14] ) ) ;
SDFFX1_HVT mem_reg_12__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[13] ) ) ;
SDFFX1_HVT mem_reg_12__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[12] ) ) ;
SDFFX1_HVT mem_reg_12__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[11] ) ) ;
SDFFX1_HVT mem_reg_12__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[10] ) ) ;
SDFFX1_HVT mem_reg_12__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[9] ) ) ;
SDFFX1_HVT mem_reg_12__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[8] ) ) ;
SDFFX1_HVT mem_reg_12__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[7] ) ) ;
SDFFX1_HVT mem_reg_12__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[6] ) ) ;
SDFFX1_HVT mem_reg_12__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[5] ) ) ;
SDFFX1_HVT mem_reg_12__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[4] ) ) ;
SDFFX1_HVT mem_reg_12__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[3] ) ) ;
SDFFX1_HVT mem_reg_12__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[2] ) ) ;
SDFFX1_HVT mem_reg_12__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[1] ) ) ;
SDFFX1_HVT mem_reg_12__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[0] ) ) ;
SDFFX1_HVT mem_reg_13__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[15] ) ) ;
SDFFX1_HVT mem_reg_13__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[14] ) ) ;
SDFFX1_HVT mem_reg_13__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[13] ) ) ;
SDFFX1_HVT mem_reg_13__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[12] ) ) ;
SDFFX1_HVT mem_reg_13__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[11] ) ) ;
SDFFX1_HVT mem_reg_13__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[10] ) ) ;
SDFFX1_HVT mem_reg_13__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[9] ) ) ;
SDFFX1_HVT mem_reg_13__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[8] ) ) ;
SDFFX1_HVT mem_reg_13__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[7] ) ) ;
SDFFX1_HVT mem_reg_13__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[6] ) ) ;
SDFFX1_HVT mem_reg_13__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[5] ) ) ;
SDFFX1_HVT mem_reg_13__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[4] ) ) ;
SDFFX1_HVT mem_reg_13__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[3] ) ) ;
SDFFX1_HVT mem_reg_13__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[2] ) ) ;
SDFFX1_HVT mem_reg_13__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[1] ) ) ;
SDFFX1_HVT mem_reg_13__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[0] ) ) ;
SDFFX1_HVT mem_reg_14__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[15] ) ) ;
SDFFX1_HVT mem_reg_14__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[14] ) ) ;
SDFFX1_HVT mem_reg_14__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[13] ) ) ;
SDFFX1_HVT mem_reg_14__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[12] ) ) ;
SDFFX1_HVT mem_reg_14__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[11] ) ) ;
SDFFX1_HVT mem_reg_14__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[10] ) ) ;
SDFFX1_HVT mem_reg_14__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[9] ) ) ;
SDFFX1_HVT mem_reg_14__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[8] ) ) ;
SDFFX1_HVT mem_reg_14__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[7] ) ) ;
SDFFX1_HVT mem_reg_14__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[6] ) ) ;
SDFFX1_HVT mem_reg_14__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[5] ) ) ;
SDFFX1_HVT mem_reg_14__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[4] ) ) ;
SDFFX1_HVT mem_reg_14__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[3] ) ) ;
SDFFX1_HVT mem_reg_14__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[2] ) ) ;
SDFFX1_HVT mem_reg_14__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[1] ) ) ;
SDFFX1_HVT mem_reg_14__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[0] ) ) ;
SDFFX1_HVT mem_reg_15__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[15] ) ) ;
SDFFX1_HVT mem_reg_15__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[14] ) ) ;
SDFFX1_HVT mem_reg_15__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[13] ) ) ;
SDFFX1_HVT mem_reg_15__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[12] ) ) ;
SDFFX1_HVT mem_reg_15__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[11] ) ) ;
SDFFX1_HVT mem_reg_15__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[10] ) ) ;
SDFFX1_HVT mem_reg_15__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[9] ) ) ;
SDFFX1_HVT mem_reg_15__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[8] ) ) ;
SDFFX1_HVT mem_reg_15__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[7] ) ) ;
SDFFX1_HVT mem_reg_15__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[6] ) ) ;
SDFFX1_HVT mem_reg_15__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[5] ) ) ;
SDFFX1_HVT mem_reg_15__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[4] ) ) ;
SDFFX1_HVT mem_reg_15__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[3] ) ) ;
SDFFX1_HVT mem_reg_15__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[2] ) ) ;
SDFFX1_HVT mem_reg_15__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[1] ) ) ;
SDFFX1_HVT mem_reg_15__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[0] ) ) ;
NAND2X0_HVT ctmi_1533 ( .A1 ( ctmn_1220 ) , .A2 ( ctmn_1221 ) , 
    .Y ( ctmn_1222 ) ) ;
NAND2X0_HVT ctmi_1537 ( .A1 ( count[4] ) , .A2 ( ctmn_1220 ) , 
    .Y ( ctmn_1223 ) ) ;
SDFFARX1_HVT wr_ptr_reg_1_ ( .D ( N26 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_wr_ptr_reg_clock_gate_wr_ptr_reg_18 ) , 
    .RSTB ( HFSNET_2 ) , .Q ( wr_ptr[1] ) , .QN ( ctmn_1268 ) ) ;
SDFFARX1_HVT wr_ptr_reg_0_ ( .D ( N27 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_wr_ptr_reg ) , .RSTB ( HFSNET_2 ) , 
    .Q ( wr_ptr[0] ) , .QN ( N27 ) ) ;
SDFFARX1_HVT rd_ptr_reg_3_ ( .D ( N29 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_rd_ptr_reg_clock_gate_rd_ptr_reg_17 ) , 
    .RSTB ( HFSNET_2 ) , .Q ( rd_ptr[3] ) , .QN ( ctmn_1226 ) ) ;
SDFFARX1_HVT rd_ptr_reg_2_ ( .D ( N30 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_rd_ptr_reg_clock_gate_rd_ptr_reg_17 ) , 
    .RSTB ( HFSNET_2 ) , .Q ( rd_ptr[2] ) , .QN ( ctmn_1227 ) ) ;
SDFFARX1_HVT rd_ptr_reg_1_ ( .D ( N31 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_rd_ptr_reg_clock_gate_rd_ptr_reg_17 ) , 
    .RSTB ( HFSNET_2 ) , .Q ( rd_ptr[1] ) , .QN ( ctmn_1233 ) ) ;
SDFFARX1_HVT rd_ptr_reg_0_ ( .D ( N32 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_rd_ptr_reg ) , .RSTB ( HFSNET_2 ) , 
    .Q ( rd_ptr[0] ) , .QN ( N32 ) ) ;
SDFFARX1_HVT count_reg_4_ ( .D ( clkgt_nextstate_net_9 ) , .SI ( 1'b0 ) , 
    .SE ( 1'b0 ) , .CLK ( clk_clock_gate_count_reg ) , .RSTB ( rst_n ) , 
    .Q ( count[4] ) , .QN ( ctmn_1221 ) ) ;
SDFFARX1_HVT count_reg_3_ ( .D ( clkgt_nextstate_net_7 ) , .SI ( 1'b0 ) , 
    .SE ( 1'b0 ) , .CLK ( clk_clock_gate_count_reg_clock_gate_count_reg_16 ) , 
    .RSTB ( HFSNET_1 ) , .Q ( count[3] ) ) ;
SDFFARX1_HVT count_reg_2_ ( .D ( clkgt_nextstate_net_5 ) , .SI ( 1'b0 ) , 
    .SE ( 1'b0 ) , .CLK ( clk_clock_gate_count_reg_clock_gate_count_reg_16 ) , 
    .RSTB ( HFSNET_1 ) , .Q ( count[2] ) ) ;
SDFFARX1_HVT count_reg_1_ ( .D ( clkgt_nextstate_net_3 ) , .SI ( 1'b0 ) , 
    .SE ( 1'b0 ) , .CLK ( clk_clock_gate_count_reg_clock_gate_count_reg_16 ) , 
    .RSTB ( rst_n ) , .Q ( count[1] ) ) ;
SDFFARX1_HVT count_reg_0_ ( .D ( clkgt_nextstate_net_0 ) , .SI ( 1'b0 ) , 
    .SE ( 1'b0 ) , .CLK ( clk_clock_gate_count_reg_clock_gate_count_reg_16 ) , 
    .RSTB ( rst_n ) , .Q ( count[0] ) , .QN ( clkgt_nextstate_net_0 ) ) ;
SDFFARX1_HVT wr_ptr_reg_3_ ( .D ( N24 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_wr_ptr_reg_clock_gate_wr_ptr_reg_18 ) , 
    .RSTB ( HFSNET_2 ) , .Q ( wr_ptr[3] ) , .QN ( ctmn_1275 ) ) ;
SDFFARX1_HVT wr_ptr_reg_2_ ( .D ( N25 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_wr_ptr_reg_clock_gate_wr_ptr_reg_18 ) , 
    .RSTB ( HFSNET_2 ) , .Q ( wr_ptr[2] ) , .QN ( ctmn_1273 ) ) ;
AND2X2_HVT ctmi_1539 ( .A1 ( ctmn_1223 ) , .A2 ( wr_en ) , .Y ( N23 ) ) ;
NAND2X0_RVT ctmi_1540 ( .A1 ( rd_en ) , .A2 ( ctmn_1222 ) , .Y ( ctmn_1224 ) ) ;
OR2X1_HVT ctmi_1542 ( .A1 ( N23 ) , .A2 ( N28 ) , .Y ( clkgt_enable_net_0 ) ) ;
CGLPPRX2_HVT clock_gate_rd_ptr_reg_17 ( .SE ( 1'b0 ) , 
    .EN ( clkgt_enable_net_1 ) , .CLK ( clk_clock_gate_rd_ptr_reg ) , 
    .GCLK ( clk_clock_gate_rd_ptr_reg_clock_gate_rd_ptr_reg_17 ) ) ;
NAND2X0_HVT ctmi_1544 ( .A1 ( N23 ) , .A2 ( N28 ) , .Y ( ctmn_1225 ) ) ;
AND3X1_HVT ctmi_352 ( .A1 ( count[1] ) , .A2 ( count[0] ) , 
    .A3 ( ctmn_1224 ) , .Y ( ctmn_1389 ) ) ;
CGLPPRX2_HVT clock_gate_count_reg_16 ( .SE ( 1'b0 ) , .EN ( ctmn_1225 ) , 
    .CLK ( clk_clock_gate_count_reg ) , 
    .GCLK ( clk_clock_gate_count_reg_clock_gate_count_reg_16 ) ) ;
NAND2X0_HVT ctmi_1748 ( .A1 ( ctmn_1265 ) , .A2 ( ctmn_1269 ) , .Y ( N26 ) ) ;
OA21X1_HVT ctmi_1742 ( .A1 ( wr_ptr[2] ) , .A2 ( ctmn_1272 ) , 
    .A3 ( ctmn_1263 ) , .Y ( N25 ) ) ;
AO21X1_HVT ctmi_1743 ( .A1 ( ctmn_1387 ) , .A2 ( phfnn_499 ) , 
    .A3 ( phfnn_500 ) , .Y ( clkgt_nextstate_net_3 ) ) ;
INVX0_HVT phfnr_buf_1007 ( .A ( ctmn_1278 ) , .Y ( phfnn_500 ) ) ;
AO22X1_HVT ctmi_1750 ( .A1 ( ctmn_1275 ) , .A2 ( phfnn_493 ) , 
    .A3 ( wr_ptr[3] ) , .A4 ( ctmn_1263 ) , .Y ( N24 ) ) ;
AO22X1_HVT ctmi_1749 ( .A1 ( ctmn_1227 ) , .A2 ( phfnn_495 ) , 
    .A3 ( rd_ptr[2] ) , .A4 ( ctmn_1237 ) , .Y ( N30 ) ) ;
AND4X1_HVT ctmi_1585 ( .A1 ( N23 ) , .A2 ( HFSNET_2 ) , .A3 ( wr_ptr[3] ) , 
    .A4 ( phfnn_493 ) , .Y ( N21 ) ) ;
AO21X1_HVT ctmi_1747 ( .A1 ( rd_ptr[3] ) , .A2 ( HFSNET_0 ) , 
    .A3 ( ctmn_1258 ) , .Y ( N29 ) ) ;
OA222X1_HVT ctmi_1744 ( .A1 ( count[1] ) , .A2 ( count[0] ) , 
    .A3 ( count[1] ) , .A4 ( ctmn_1224 ) , .A5 ( count[0] ) , .A6 ( wr_en ) , 
    .Y ( ctmn_1387 ) ) ;
INVX0_HVT phfnr_buf_1000 ( .A ( ctmn_1263 ) , .Y ( phfnn_493 ) ) ;
NAND3X0_HVT ctmi_1586 ( .A1 ( wr_ptr[0] ) , .A2 ( wr_ptr[1] ) , 
    .A3 ( wr_ptr[2] ) , .Y ( ctmn_1263 ) ) ;
NAND2X0_HVT ctmi_1746 ( .A1 ( ctmn_1234 ) , .A2 ( ctmn_1229 ) , .Y ( N31 ) ) ;
OAI22X1_HVT ctmi_1751 ( .A1 ( count[4] ) , .A2 ( ctmn_1390 ) , 
    .A3 ( ctmn_1391 ) , .A4 ( ctmn_1220 ) , .Y ( clkgt_nextstate_net_9 ) ) ;
INVX0_HVT phfnr_buf_999 ( .A ( ctmn_1265 ) , .Y ( phfnn_492 ) ) ;
NAND3X0_HVT ctmi_1752 ( .A1 ( count[3] ) , .A2 ( count[2] ) , 
    .A3 ( ctmn_1389 ) , .Y ( ctmn_1390 ) ) ;
INVX0_HVT phfnr_buf_1001 ( .A ( ctmn_1229 ) , .Y ( phfnn_494 ) ) ;
NAND2X0_HVT ctmi_1754 ( .A1 ( count[4] ) , .A2 ( ctmn_1390 ) , 
    .Y ( ctmn_1391 ) ) ;
AND2X1_HVT ctmi_1588 ( .A1 ( phfnn_492 ) , .A2 ( ctmn_1267 ) , .Y ( N18 ) ) ;
NAND2X0_HVT ctmi_1589 ( .A1 ( wr_ptr[1] ) , .A2 ( N27 ) , .Y ( ctmn_1265 ) ) ;
INVX0_HVT phfnr_buf_1002 ( .A ( ctmn_1237 ) , .Y ( phfnn_495 ) ) ;
AND4X1_HVT ctmi_1591 ( .A1 ( N23 ) , .A2 ( wr_ptr[2] ) , .A3 ( HFSNET_2 ) , 
    .A4 ( wr_ptr[3] ) , .Y ( ctmn_1267 ) ) ;
AND2X1_HVT ctmi_1592 ( .A1 ( ctmn_1267 ) , .A2 ( phfnn_496 ) , .Y ( N17 ) ) ;
NAND2X0_HVT ctmi_1593 ( .A1 ( wr_ptr[0] ) , .A2 ( ctmn_1268 ) , 
    .Y ( ctmn_1269 ) ) ;
INVX0_HVT phfnr_buf_1003 ( .A ( ctmn_1269 ) , .Y ( phfnn_496 ) ) ;
INVX0_HVT phfnr_buf_1004 ( .A ( ctmn_1234 ) , .Y ( phfnn_497 ) ) ;
AND2X1_HVT ctmi_1596 ( .A1 ( ctmn_1267 ) , .A2 ( ctmn_1271 ) , .Y ( N16 ) ) ;
AND2X1_HVT ctmi_1597 ( .A1 ( N27 ) , .A2 ( ctmn_1268 ) , .Y ( ctmn_1271 ) ) ;
AND2X1_HVT ctmi_1598 ( .A1 ( ctmn_1272 ) , .A2 ( ctmn_1274 ) , .Y ( N14 ) ) ;
AND2X1_HVT ctmi_1599 ( .A1 ( wr_ptr[0] ) , .A2 ( wr_ptr[1] ) , 
    .Y ( ctmn_1272 ) ) ;
AND4X1_HVT ctmi_1600 ( .A1 ( ctmn_1273 ) , .A2 ( N23 ) , .A3 ( HFSNET_2 ) , 
    .A4 ( wr_ptr[3] ) , .Y ( ctmn_1274 ) ) ;
XOR2X1_HVT ctmi_1616 ( .A1 ( ctmn_1280 ) , .A2 ( count[2] ) , 
    .Y ( clkgt_nextstate_net_5 ) ) ;
AND2X1_HVT ctmi_1605 ( .A1 ( ctmn_1272 ) , .A2 ( ctmn_1276 ) , .Y ( N10 ) ) ;
INVX0_HVT HFSINV_636_1047 ( .A ( ctmn_1246 ) , .Y ( HFSNET_0 ) ) ;
AND2X1_HVT ctmi_1602 ( .A1 ( phfnn_492 ) , .A2 ( ctmn_1274 ) , .Y ( N13 ) ) ;
AND2X1_HVT ctmi_1603 ( .A1 ( phfnn_496 ) , .A2 ( ctmn_1274 ) , .Y ( N12 ) ) ;
AND2X1_HVT ctmi_1604 ( .A1 ( ctmn_1271 ) , .A2 ( ctmn_1274 ) , .Y ( N11 ) ) ;
NAND2X0_HVT ctmi_1617 ( .A1 ( ctmn_1278 ) , .A2 ( phfnn_499 ) , 
    .Y ( ctmn_1280 ) ) ;
AND4X1_HVT ctmi_1606 ( .A1 ( ctmn_1275 ) , .A2 ( N23 ) , .A3 ( wr_ptr[2] ) , 
    .A4 ( HFSNET_2 ) , .Y ( ctmn_1276 ) ) ;
INVX0_HVT ctmi_28 ( .A ( ctmn_1224 ) , .Y ( N28 ) ) ;
AND2X1_HVT ctmi_1608 ( .A1 ( phfnn_492 ) , .A2 ( ctmn_1276 ) , .Y ( N9 ) ) ;
AND2X1_HVT ctmi_1609 ( .A1 ( phfnn_496 ) , .A2 ( ctmn_1276 ) , .Y ( N7 ) ) ;
AND2X1_HVT ctmi_1610 ( .A1 ( ctmn_1271 ) , .A2 ( ctmn_1276 ) , .Y ( N6 ) ) ;
AND2X1_HVT ctmi_1611 ( .A1 ( ctmn_1272 ) , .A2 ( ctmn_1277 ) , .Y ( N5 ) ) ;
AND4X1_HVT ctmi_1612 ( .A1 ( ctmn_1275 ) , .A2 ( ctmn_1273 ) , .A3 ( N23 ) , 
    .A4 ( HFSNET_2 ) , .Y ( ctmn_1277 ) ) ;
AND2X1_HVT ctmi_1613 ( .A1 ( phfnn_492 ) , .A2 ( ctmn_1277 ) , .Y ( N4 ) ) ;
AND2X1_HVT ctmi_1614 ( .A1 ( phfnn_496 ) , .A2 ( ctmn_1277 ) , .Y ( N3 ) ) ;
AND2X1_HVT ctmi_1615 ( .A1 ( ctmn_1271 ) , .A2 ( ctmn_1277 ) , .Y ( N2 ) ) ;
OR3X1_HVT ctmi_1618 ( .A1 ( count[1] ) , .A2 ( count[0] ) , .A3 ( N23 ) , 
    .Y ( ctmn_1278 ) ) ;
AO221X1_HVT ctmi_682 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[15] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[15] ) , .A5 ( ctmn_304 ) , 
    .Y ( dout[15] ) ) ;
XNOR2X1_HVT ctmi_1620 ( .A1 ( count[3] ) , .A2 ( ctmn_1281 ) , 
    .Y ( clkgt_nextstate_net_7 ) ) ;
MUX21X1_HVT ctmi_1621 ( .A1 ( ctmn_1278 ) , .A2 ( phfnn_499 ) , 
    .S0 ( count[2] ) , .Y ( ctmn_1281 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg ( .SE ( 1'b0 ) , .EN ( N2 ) , .CLK ( clk ) , 
    .GCLK ( clk_clock_gate_mem_reg ) ) ;
AO221X1_HVT ctmi_712 ( .A1 ( ctmn_1242 ) , .A2 ( mem_14_[0] ) , 
    .A3 ( ctmn_1257 ) , .A4 ( mem_4_[0] ) , .A5 ( ctmn_319 ) , 
    .Y ( dout[0] ) ) ;
AO222X1_HVT ctmi_1623 ( .A1 ( ctmn_1240 ) , .A2 ( mem_11_[1] ) , 
    .A3 ( ctmn_1236 ) , .A4 ( mem_5_[1] ) , .A5 ( ctmn_1231 ) , 
    .A6 ( mem_2_[1] ) , .Y ( ctmn_1282_CDR1 ) ) ;
OR3X1_HVT ctmi_713 ( .A1 ( ctmn_1256 ) , .A2 ( ctmn_1261 ) , 
    .A3 ( ctmn_1241 ) , .Y ( ctmn_319 ) ) ;
AO221X1_HVT ctmi_1625 ( .A1 ( ctmn_1244 ) , .A2 ( mem_12_[1] ) , 
    .A3 ( ctmn_1245 ) , .A4 ( mem_3_[1] ) , .A5 ( ctmn_1285_CDR1 ) , 
    .Y ( ctmn_1286_CDR1 ) ) ;
AO221X1_HVT ctmi_1626 ( .A1 ( ctmn_1248 ) , .A2 ( mem_1_[1] ) , 
    .A3 ( ctmn_1246 ) , .A4 ( mem_15_[1] ) , .A5 ( ctmn_1284 ) , 
    .Y ( ctmn_1285_CDR1 ) ) ;
AO221X1_HVT ctmi_1627 ( .A1 ( mem_6_[1] ) , .A2 ( ctmn_1249 ) , 
    .A3 ( mem_8_[1] ) , .A4 ( ctmn_1250 ) , .A5 ( ctmn_1283 ) , 
    .Y ( ctmn_1284 ) ) ;
AO221X1_HVT ctmi_710 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[1] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[1] ) , .A5 ( ctmn_318 ) , 
    .Y ( dout[1] ) ) ;
AO222X1_HVT ctmi_1631 ( .A1 ( ctmn_1236 ) , .A2 ( mem_5_[2] ) , 
    .A3 ( ctmn_1231 ) , .A4 ( mem_2_[2] ) , .A5 ( ctmn_1240 ) , 
    .A6 ( mem_11_[2] ) , .Y ( ctmn_1289 ) ) ;
OR3X1_HVT ctmi_711 ( .A1 ( ctmn_1286_CDR1 ) , .A2 ( ctmn_1287 ) , 
    .A3 ( ctmn_1282_CDR1 ) , .Y ( ctmn_318 ) ) ;
AO221X1_HVT ctmi_1633 ( .A1 ( ctmn_1244 ) , .A2 ( mem_12_[2] ) , 
    .A3 ( ctmn_1245 ) , .A4 ( mem_3_[2] ) , .A5 ( ctmn_1292 ) , 
    .Y ( ctmn_1293 ) ) ;
AO221X1_HVT ctmi_1634 ( .A1 ( ctmn_1246 ) , .A2 ( mem_15_[2] ) , 
    .A3 ( ctmn_1248 ) , .A4 ( mem_1_[2] ) , .A5 ( ctmn_1291 ) , 
    .Y ( ctmn_1292 ) ) ;
AO221X1_HVT ctmi_1635 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[2] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[2] ) , .A5 ( ctmn_1290 ) , 
    .Y ( ctmn_1291 ) ) ;
AO22X1_HVT ctmi_1636 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[2] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[2] ) , .Y ( ctmn_1290 ) ) ;
AO222X1_HVT ctmi_1637 ( .A1 ( ctmn_1258 ) , .A2 ( mem_7_[2] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[2] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[2] ) , .Y ( ctmn_1294 ) ) ;
AO221X1_HVT ctmi_708 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[2] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[2] ) , .A5 ( ctmn_317 ) , 
    .Y ( dout[2] ) ) ;
AO222X1_HVT ctmi_1639 ( .A1 ( ctmn_1236 ) , .A2 ( mem_5_[3] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[3] ) , .A5 ( ctmn_1240 ) , 
    .A6 ( mem_11_[3] ) , .Y ( ctmn_1296_CDR1 ) ) ;
OR3X1_HVT ctmi_709 ( .A1 ( ctmn_1293 ) , .A2 ( ctmn_1294 ) , 
    .A3 ( ctmn_1289 ) , .Y ( ctmn_317 ) ) ;
AO221X1_HVT ctmi_1641 ( .A1 ( ctmn_1245 ) , .A2 ( mem_3_[3] ) , 
    .A3 ( ctmn_1244 ) , .A4 ( mem_12_[3] ) , .A5 ( ctmn_1299 ) , 
    .Y ( ctmn_1300 ) ) ;
AO221X1_HVT ctmi_1642 ( .A1 ( ctmn_1246 ) , .A2 ( mem_15_[3] ) , 
    .A3 ( ctmn_1248 ) , .A4 ( mem_1_[3] ) , .A5 ( ctmn_1298 ) , 
    .Y ( ctmn_1299 ) ) ;
AO221X1_HVT ctmi_1643 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[3] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[3] ) , .A5 ( ctmn_1297 ) , 
    .Y ( ctmn_1298 ) ) ;
AO22X1_HVT ctmi_1644 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[3] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[3] ) , .Y ( ctmn_1297 ) ) ;
AO222X1_HVT ctmi_1645 ( .A1 ( ctmn_1258 ) , .A2 ( mem_7_[3] ) , 
    .A3 ( ctmn_1231 ) , .A4 ( mem_2_[3] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[3] ) , .Y ( ctmn_1301_CDR1 ) ) ;
AO221X2_HVT ctmi_706 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[3] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[3] ) , .A5 ( ctmn_316 ) , 
    .Y ( dout[3] ) ) ;
AO222X1_HVT ctmi_1647 ( .A1 ( ctmn_1231 ) , .A2 ( mem_2_[4] ) , 
    .A3 ( ctmn_1240 ) , .A4 ( mem_11_[4] ) , .A5 ( ctmn_1236 ) , 
    .A6 ( mem_5_[4] ) , .Y ( ctmn_1303_CDR1 ) ) ;
OR3X1_HVT ctmi_707 ( .A1 ( ctmn_1300 ) , .A2 ( ctmn_1301_CDR1 ) , 
    .A3 ( ctmn_1296_CDR1 ) , .Y ( ctmn_316 ) ) ;
AO221X1_HVT ctmi_1649 ( .A1 ( ctmn_1244 ) , .A2 ( mem_12_[4] ) , 
    .A3 ( ctmn_1245 ) , .A4 ( mem_3_[4] ) , .A5 ( ctmn_1306 ) , 
    .Y ( ctmn_1307 ) ) ;
AO221X1_HVT ctmi_1650 ( .A1 ( ctmn_1246 ) , .A2 ( mem_15_[4] ) , 
    .A3 ( ctmn_1248 ) , .A4 ( mem_1_[4] ) , .A5 ( ctmn_1305 ) , 
    .Y ( ctmn_1306 ) ) ;
AO221X1_HVT ctmi_1651 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[4] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[4] ) , .A5 ( ctmn_1304 ) , 
    .Y ( ctmn_1305 ) ) ;
AO22X1_HVT ctmi_1652 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[4] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[4] ) , .Y ( ctmn_1304 ) ) ;
AO222X1_HVT ctmi_1653 ( .A1 ( ctmn_1258 ) , .A2 ( mem_7_[4] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[4] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[4] ) , .Y ( ctmn_1308 ) ) ;
AO221X1_HVT ctmi_704 ( .A1 ( ctmn_1242 ) , .A2 ( mem_14_[4] ) , 
    .A3 ( ctmn_1257 ) , .A4 ( mem_4_[4] ) , .A5 ( ctmn_315_CDR1 ) , 
    .Y ( dout[4] ) ) ;
AO222X1_HVT ctmi_1655 ( .A1 ( ctmn_1236 ) , .A2 ( mem_5_[5] ) , 
    .A3 ( ctmn_1231 ) , .A4 ( mem_2_[5] ) , .A5 ( ctmn_1240 ) , 
    .A6 ( mem_11_[5] ) , .Y ( ctmn_1310_CDR1 ) ) ;
CGLPPRX2_HVT clock_gate_count_reg ( .SE ( 1'b0 ) , 
    .EN ( clkgt_enable_net_0 ) , .CLK ( clk ) , 
    .GCLK ( clk_clock_gate_count_reg ) ) ;
OR3X1_HVT ctmi_705 ( .A1 ( ctmn_1307 ) , .A2 ( ctmn_1308 ) , 
    .A3 ( ctmn_1303_CDR1 ) , .Y ( ctmn_315_CDR1 ) ) ;
AO221X1_HVT ctmi_1657 ( .A1 ( ctmn_1244 ) , .A2 ( mem_12_[5] ) , 
    .A3 ( ctmn_1245 ) , .A4 ( mem_3_[5] ) , .A5 ( ctmn_1313 ) , 
    .Y ( ctmn_1314 ) ) ;
AO221X1_HVT ctmi_1658 ( .A1 ( ctmn_1246 ) , .A2 ( mem_15_[5] ) , 
    .A3 ( ctmn_1248 ) , .A4 ( mem_1_[5] ) , .A5 ( ctmn_1312 ) , 
    .Y ( ctmn_1313 ) ) ;
AO221X1_HVT ctmi_1659 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[5] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[5] ) , .A5 ( ctmn_1311 ) , 
    .Y ( ctmn_1312 ) ) ;
AO22X1_HVT ctmi_1660 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[5] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[5] ) , .Y ( ctmn_1311 ) ) ;
AO222X1_HVT ctmi_1661 ( .A1 ( ctmn_1259 ) , .A2 ( mem_9_[5] ) , 
    .A3 ( ctmn_1258 ) , .A4 ( mem_7_[5] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[5] ) , .Y ( ctmn_1315_CDR1 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_1 ( .SE ( 1'b0 ) , .EN ( N13 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_1 ) ) ;
AO221X1_HVT ctmi_702 ( .A1 ( ctmn_1242 ) , .A2 ( mem_14_[5] ) , 
    .A3 ( ctmn_1257 ) , .A4 ( mem_4_[5] ) , .A5 ( ctmn_314 ) , 
    .Y ( dout[5] ) ) ;
AO222X1_HVT ctmi_1663 ( .A1 ( ctmn_1231 ) , .A2 ( mem_2_[6] ) , 
    .A3 ( ctmn_1240 ) , .A4 ( mem_11_[6] ) , .A5 ( ctmn_1236 ) , 
    .A6 ( mem_5_[6] ) , .Y ( ctmn_1317 ) ) ;
OR3X1_HVT ctmi_703 ( .A1 ( ctmn_1314 ) , .A2 ( ctmn_1315_CDR1 ) , 
    .A3 ( ctmn_1310_CDR1 ) , .Y ( ctmn_314 ) ) ;
AO221X1_HVT ctmi_1665 ( .A1 ( ctmn_1245 ) , .A2 ( mem_3_[6] ) , 
    .A3 ( ctmn_1244 ) , .A4 ( mem_12_[6] ) , .A5 ( ctmn_1320 ) , 
    .Y ( ctmn_1321 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_7 ( .SE ( 1'b0 ) , .EN ( N3 ) , .CLK ( clk ) , 
    .GCLK ( clk_clock_gate_mem_reg_7 ) ) ;
AO221X1_HVT ctmi_1666 ( .A1 ( ctmn_1246 ) , .A2 ( mem_15_[6] ) , 
    .A3 ( ctmn_1248 ) , .A4 ( mem_1_[6] ) , .A5 ( ctmn_1319 ) , 
    .Y ( ctmn_1320 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_8 ( .SE ( 1'b0 ) , .EN ( N4 ) , .CLK ( clk ) , 
    .GCLK ( clk_clock_gate_mem_reg_8 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_4 ( .SE ( 1'b0 ) , .EN ( N17 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_4 ) ) ;
AO221X1_HVT ctmi_1667 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[6] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[6] ) , .A5 ( ctmn_1318 ) , 
    .Y ( ctmn_1319 ) ) ;
AO22X1_HVT ctmi_1668 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[6] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[6] ) , .Y ( ctmn_1318 ) ) ;
AO222X1_HVT ctmi_1669 ( .A1 ( ctmn_1258 ) , .A2 ( mem_7_[6] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[6] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[6] ) , .Y ( ctmn_1322 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_13 ( .SE ( 1'b0 ) , .EN ( N10 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_13 ) ) ;
AO221X1_HVT ctmi_700 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[6] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[6] ) , .A5 ( ctmn_313 ) , 
    .Y ( dout[6] ) ) ;
AO222X1_HVT ctmi_1671 ( .A1 ( ctmn_1236 ) , .A2 ( mem_5_[7] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[7] ) , .A5 ( ctmn_1240 ) , 
    .A6 ( mem_11_[7] ) , .Y ( ctmn_1324_CDR1 ) ) ;
OR3X1_HVT ctmi_701 ( .A1 ( ctmn_1321 ) , .A2 ( ctmn_1322 ) , 
    .A3 ( ctmn_1317 ) , .Y ( ctmn_313 ) ) ;
AO221X1_HVT ctmi_1673 ( .A1 ( ctmn_1244 ) , .A2 ( mem_12_[7] ) , 
    .A3 ( ctmn_1245 ) , .A4 ( mem_3_[7] ) , .A5 ( ctmn_1327 ) , 
    .Y ( ctmn_1328 ) ) ;
AO221X1_HVT ctmi_1674 ( .A1 ( ctmn_1246 ) , .A2 ( mem_15_[7] ) , 
    .A3 ( ctmn_1248 ) , .A4 ( mem_1_[7] ) , .A5 ( ctmn_1326 ) , 
    .Y ( ctmn_1327 ) ) ;
AO221X1_HVT ctmi_1675 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[7] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[7] ) , .A5 ( ctmn_1325 ) , 
    .Y ( ctmn_1326 ) ) ;
AO22X1_HVT ctmi_1676 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[7] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[7] ) , .Y ( ctmn_1325 ) ) ;
AO222X1_HVT ctmi_1677 ( .A1 ( ctmn_1258 ) , .A2 ( mem_7_[7] ) , 
    .A3 ( ctmn_1231 ) , .A4 ( mem_2_[7] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[7] ) , .Y ( ctmn_1329_CDR1 ) ) ;
AO221X1_HVT ctmi_698 ( .A1 ( ctmn_1242 ) , .A2 ( mem_14_[7] ) , 
    .A3 ( ctmn_1257 ) , .A4 ( mem_4_[7] ) , .A5 ( ctmn_312_CDR1 ) , 
    .Y ( dout[7] ) ) ;
AO222X1_HVT ctmi_1679 ( .A1 ( ctmn_1240 ) , .A2 ( mem_11_[8] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[8] ) , .A5 ( ctmn_1236 ) , 
    .A6 ( mem_5_[8] ) , .Y ( ctmn_1331_CDR1 ) ) ;
OR3X1_HVT ctmi_699 ( .A1 ( ctmn_1328 ) , .A2 ( ctmn_1329_CDR1 ) , 
    .A3 ( ctmn_1324_CDR1 ) , .Y ( ctmn_312_CDR1 ) ) ;
AO221X1_HVT ctmi_1681 ( .A1 ( ctmn_1244 ) , .A2 ( mem_12_[8] ) , 
    .A3 ( ctmn_1245 ) , .A4 ( mem_3_[8] ) , .A5 ( ctmn_1334_CDR1 ) , 
    .Y ( ctmn_1335_CDR1 ) ) ;
AO221X1_HVT ctmi_1682 ( .A1 ( ctmn_1246 ) , .A2 ( mem_15_[8] ) , 
    .A3 ( ctmn_1248 ) , .A4 ( mem_1_[8] ) , .A5 ( ctmn_1333_CDR1 ) , 
    .Y ( ctmn_1334_CDR1 ) ) ;
AO221X1_HVT ctmi_1683 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[8] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[8] ) , .A5 ( ctmn_1332_CDR1 ) , 
    .Y ( ctmn_1333_CDR1 ) ) ;
AO22X1_HVT ctmi_1684 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[8] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[8] ) , .Y ( ctmn_1332_CDR1 ) ) ;
AO222X1_HVT ctmi_1685 ( .A1 ( ctmn_1260 ) , .A2 ( mem_0_[8] ) , 
    .A3 ( ctmn_1258 ) , .A4 ( mem_7_[8] ) , .A5 ( ctmn_1231 ) , 
    .A6 ( mem_2_[8] ) , .Y ( ctmn_1336_CDR1 ) ) ;
AO221X1_HVT ctmi_696 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[8] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[8] ) , .A5 ( ctmn_311 ) , 
    .Y ( dout[8] ) ) ;
AO222X1_HVT ctmi_1687 ( .A1 ( ctmn_1231 ) , .A2 ( mem_2_[9] ) , 
    .A3 ( ctmn_1240 ) , .A4 ( mem_11_[9] ) , .A5 ( ctmn_1259 ) , 
    .A6 ( mem_9_[9] ) , .Y ( ctmn_1338_CDR1 ) ) ;
OR3X1_HVT ctmi_697 ( .A1 ( ctmn_1335_CDR1 ) , .A2 ( ctmn_1336_CDR1 ) , 
    .A3 ( ctmn_1331_CDR1 ) , .Y ( ctmn_311 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_2 ( .SE ( 1'b0 ) , .EN ( N14 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_2 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_3 ( .SE ( 1'b0 ) , .EN ( N16 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_3 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_5 ( .SE ( 1'b0 ) , .EN ( N18 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_5 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_6 ( .SE ( 1'b0 ) , .EN ( N21 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_6 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_9 ( .SE ( 1'b0 ) , .EN ( N5 ) , .CLK ( clk ) , 
    .GCLK ( clk_clock_gate_mem_reg_9 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_10 ( .SE ( 1'b0 ) , .EN ( N6 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_10 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_11 ( .SE ( 1'b0 ) , .EN ( N7 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_11 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_12 ( .SE ( 1'b0 ) , .EN ( N9 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_12 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_14 ( .SE ( 1'b0 ) , .EN ( N11 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_14 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_15 ( .SE ( 1'b0 ) , .EN ( N12 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_15 ) ) ;
CGLPPRX2_HVT clock_gate_rd_ptr_reg ( .SE ( 1'b0 ) , .EN ( N28 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_rd_ptr_reg ) ) ;
CGLPPRX2_HVT clock_gate_wr_ptr_reg ( .SE ( 1'b0 ) , .EN ( N23 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_wr_ptr_reg ) ) ;
AO221X1_HVT ctmi_1689 ( .A1 ( ctmn_1244 ) , .A2 ( mem_12_[9] ) , 
    .A3 ( ctmn_1245 ) , .A4 ( mem_3_[9] ) , .A5 ( ctmn_1341_CDR1 ) , 
    .Y ( ctmn_1342_CDR1 ) ) ;
AO221X1_HVT ctmi_1690 ( .A1 ( ctmn_1246 ) , .A2 ( mem_15_[9] ) , 
    .A3 ( ctmn_1248 ) , .A4 ( mem_1_[9] ) , .A5 ( ctmn_1340_CDR1 ) , 
    .Y ( ctmn_1341_CDR1 ) ) ;
AO221X1_HVT ctmi_1691 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[9] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[9] ) , .A5 ( ctmn_1339_CDR1 ) , 
    .Y ( ctmn_1340_CDR1 ) ) ;
AO22X1_HVT ctmi_1692 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[9] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[9] ) , .Y ( ctmn_1339_CDR1 ) ) ;
AO222X1_HVT ctmi_1693 ( .A1 ( ctmn_1236 ) , .A2 ( mem_5_[9] ) , 
    .A3 ( ctmn_1258 ) , .A4 ( mem_7_[9] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[9] ) , .Y ( ctmn_1343_CDR1 ) ) ;
AO221X1_HVT ctmi_694 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[9] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[9] ) , .A5 ( ctmn_310 ) , 
    .Y ( dout[9] ) ) ;
AO222X1_HVT ctmi_1695 ( .A1 ( ctmn_1240 ) , .A2 ( mem_11_[10] ) , 
    .A3 ( ctmn_1231 ) , .A4 ( mem_2_[10] ) , .A5 ( ctmn_1236 ) , 
    .A6 ( mem_5_[10] ) , .Y ( ctmn_1345_CDR1 ) ) ;
OR3X1_HVT ctmi_695 ( .A1 ( ctmn_1342_CDR1 ) , .A2 ( ctmn_1343_CDR1 ) , 
    .A3 ( ctmn_1338_CDR1 ) , .Y ( ctmn_310 ) ) ;
AO221X1_HVT ctmi_1697 ( .A1 ( ctmn_1244 ) , .A2 ( mem_12_[10] ) , 
    .A3 ( ctmn_1245 ) , .A4 ( mem_3_[10] ) , .A5 ( ctmn_1348_CDR1 ) , 
    .Y ( ctmn_1349_CDR1 ) ) ;
AO221X1_HVT ctmi_1698 ( .A1 ( ctmn_1248 ) , .A2 ( mem_1_[10] ) , 
    .A3 ( ctmn_1246 ) , .A4 ( mem_15_[10] ) , .A5 ( ctmn_1347 ) , 
    .Y ( ctmn_1348_CDR1 ) ) ;
AO221X1_HVT ctmi_1699 ( .A1 ( ctmn_1250 ) , .A2 ( mem_8_[10] ) , 
    .A3 ( ctmn_1249 ) , .A4 ( mem_6_[10] ) , .A5 ( ctmn_1346 ) , 
    .Y ( ctmn_1347 ) ) ;
AO22X1_HVT ctmi_1700 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[10] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[10] ) , .Y ( ctmn_1346 ) ) ;
AO222X1_HVT ctmi_1701 ( .A1 ( ctmn_1258 ) , .A2 ( mem_7_[10] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[10] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[10] ) , .Y ( ctmn_1350 ) ) ;
AO221X1_HVT ctmi_692 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[10] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[10] ) , .A5 ( ctmn_309 ) , 
    .Y ( dout[10] ) ) ;
AO222X1_HVT ctmi_1703 ( .A1 ( ctmn_1231 ) , .A2 ( mem_2_[11] ) , 
    .A3 ( ctmn_1240 ) , .A4 ( mem_11_[11] ) , .A5 ( ctmn_1236 ) , 
    .A6 ( mem_5_[11] ) , .Y ( ctmn_1352 ) ) ;
OR3X1_HVT ctmi_693 ( .A1 ( ctmn_1349_CDR1 ) , .A2 ( ctmn_1350 ) , 
    .A3 ( ctmn_1345_CDR1 ) , .Y ( ctmn_309 ) ) ;
AO221X1_HVT ctmi_1705 ( .A1 ( ctmn_1244 ) , .A2 ( mem_12_[11] ) , 
    .A3 ( ctmn_1245 ) , .A4 ( mem_3_[11] ) , .A5 ( ctmn_1355 ) , 
    .Y ( ctmn_1356 ) ) ;
AO221X1_HVT ctmi_1706 ( .A1 ( ctmn_1246 ) , .A2 ( mem_15_[11] ) , 
    .A3 ( ctmn_1248 ) , .A4 ( mem_1_[11] ) , .A5 ( ctmn_1354 ) , 
    .Y ( ctmn_1355 ) ) ;
AO221X1_HVT ctmi_1707 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[11] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[11] ) , .A5 ( ctmn_1353 ) , 
    .Y ( ctmn_1354 ) ) ;
AO22X1_HVT ctmi_1708 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[11] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[11] ) , .Y ( ctmn_1353 ) ) ;
AO222X1_HVT ctmi_1709 ( .A1 ( ctmn_1258 ) , .A2 ( mem_7_[11] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[11] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[11] ) , .Y ( ctmn_1357 ) ) ;
AO221X1_HVT ctmi_690 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[11] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[11] ) , .A5 ( ctmn_308 ) , 
    .Y ( dout[11] ) ) ;
AO222X1_HVT ctmi_1711 ( .A1 ( ctmn_1259 ) , .A2 ( mem_9_[12] ) , 
    .A3 ( ctmn_1236 ) , .A4 ( mem_5_[12] ) , .A5 ( ctmn_1231 ) , 
    .A6 ( mem_2_[12] ) , .Y ( ctmn_1359_CDR1 ) ) ;
OR3X1_HVT ctmi_691 ( .A1 ( ctmn_1356 ) , .A2 ( ctmn_1357 ) , 
    .A3 ( ctmn_1352 ) , .Y ( ctmn_308 ) ) ;
AO221X1_HVT ctmi_1713 ( .A1 ( ctmn_1244 ) , .A2 ( mem_12_[12] ) , 
    .A3 ( ctmn_1245 ) , .A4 ( mem_3_[12] ) , .A5 ( ctmn_1362_CDR1 ) , 
    .Y ( ctmn_1363_CDR1 ) ) ;
AO221X1_HVT ctmi_1714 ( .A1 ( ctmn_1246 ) , .A2 ( mem_15_[12] ) , 
    .A3 ( ctmn_1248 ) , .A4 ( mem_1_[12] ) , .A5 ( ctmn_1361_CDR1 ) , 
    .Y ( ctmn_1362_CDR1 ) ) ;
AO221X1_HVT ctmi_1715 ( .A1 ( ctmn_1250 ) , .A2 ( mem_8_[12] ) , 
    .A3 ( ctmn_1249 ) , .A4 ( mem_6_[12] ) , .A5 ( ctmn_1360 ) , 
    .Y ( ctmn_1361_CDR1 ) ) ;
AO22X1_HVT ctmi_1716 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[12] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[12] ) , .Y ( ctmn_1360 ) ) ;
AO222X1_HVT ctmi_1717 ( .A1 ( ctmn_1240 ) , .A2 ( mem_11_[12] ) , 
    .A3 ( ctmn_1258 ) , .A4 ( mem_7_[12] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[12] ) , .Y ( ctmn_1364_CDR1 ) ) ;
AO221X1_HVT ctmi_688 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[12] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[12] ) , .A5 ( ctmn_307 ) , 
    .Y ( dout[12] ) ) ;
AO222X1_HVT ctmi_1719 ( .A1 ( ctmn_1231 ) , .A2 ( mem_2_[13] ) , 
    .A3 ( ctmn_1236 ) , .A4 ( mem_5_[13] ) , .A5 ( ctmn_1240 ) , 
    .A6 ( mem_11_[13] ) , .Y ( ctmn_1366 ) ) ;
OR3X1_HVT ctmi_689 ( .A1 ( ctmn_1363_CDR1 ) , .A2 ( ctmn_1364_CDR1 ) , 
    .A3 ( ctmn_1359_CDR1 ) , .Y ( ctmn_307 ) ) ;
AO221X1_HVT ctmi_1721 ( .A1 ( ctmn_1244 ) , .A2 ( mem_12_[13] ) , 
    .A3 ( ctmn_1245 ) , .A4 ( mem_3_[13] ) , .A5 ( ctmn_1369 ) , 
    .Y ( ctmn_1370 ) ) ;
AO221X1_HVT ctmi_1722 ( .A1 ( ctmn_1248 ) , .A2 ( mem_1_[13] ) , 
    .A3 ( ctmn_1246 ) , .A4 ( mem_15_[13] ) , .A5 ( ctmn_1368_CDR1 ) , 
    .Y ( ctmn_1369 ) ) ;
AO221X1_HVT ctmi_1723 ( .A1 ( ctmn_1250 ) , .A2 ( mem_8_[13] ) , 
    .A3 ( ctmn_1249 ) , .A4 ( mem_6_[13] ) , .A5 ( ctmn_1367 ) , 
    .Y ( ctmn_1368_CDR1 ) ) ;
AO22X1_HVT ctmi_1724 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[13] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[13] ) , .Y ( ctmn_1367 ) ) ;
AO222X1_HVT ctmi_1725 ( .A1 ( ctmn_1260 ) , .A2 ( mem_0_[13] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[13] ) , .A5 ( ctmn_1258 ) , 
    .A6 ( mem_7_[13] ) , .Y ( ctmn_1371 ) ) ;
AO221X1_HVT ctmi_686 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[13] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[13] ) , .A5 ( ctmn_306 ) , 
    .Y ( dout[13] ) ) ;
AO222X1_HVT ctmi_1727 ( .A1 ( ctmn_1236 ) , .A2 ( mem_5_[14] ) , 
    .A3 ( ctmn_1231 ) , .A4 ( mem_2_[14] ) , .A5 ( ctmn_1240 ) , 
    .A6 ( mem_11_[14] ) , .Y ( ctmn_1373_CDR1 ) ) ;
OR3X1_HVT ctmi_687 ( .A1 ( ctmn_1370 ) , .A2 ( ctmn_1371 ) , 
    .A3 ( ctmn_1366 ) , .Y ( ctmn_306 ) ) ;
AO221X1_HVT ctmi_1729 ( .A1 ( ctmn_1244 ) , .A2 ( mem_12_[14] ) , 
    .A3 ( ctmn_1245 ) , .A4 ( mem_3_[14] ) , .A5 ( ctmn_1376 ) , 
    .Y ( ctmn_1377 ) ) ;
AO221X1_HVT ctmi_1730 ( .A1 ( ctmn_1246 ) , .A2 ( mem_15_[14] ) , 
    .A3 ( ctmn_1248 ) , .A4 ( mem_1_[14] ) , .A5 ( ctmn_1375 ) , 
    .Y ( ctmn_1376 ) ) ;
AO221X1_HVT ctmi_1731 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[14] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[14] ) , .A5 ( ctmn_1374 ) , 
    .Y ( ctmn_1375 ) ) ;
AO22X1_HVT ctmi_1732 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[14] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[14] ) , .Y ( ctmn_1374 ) ) ;
AO222X1_HVT ctmi_1733 ( .A1 ( ctmn_1258 ) , .A2 ( mem_7_[14] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[14] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[14] ) , .Y ( ctmn_1378_CDR1 ) ) ;
AO221X1_HVT ctmi_684 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[14] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[14] ) , .A5 ( ctmn_305 ) , 
    .Y ( dout[14] ) ) ;
AO222X1_HVT ctmi_1735 ( .A1 ( ctmn_1236 ) , .A2 ( mem_5_[15] ) , 
    .A3 ( ctmn_1240 ) , .A4 ( mem_11_[15] ) , .A5 ( ctmn_1231 ) , 
    .A6 ( mem_2_[15] ) , .Y ( ctmn_1380 ) ) ;
OR3X1_HVT ctmi_685 ( .A1 ( ctmn_1377 ) , .A2 ( ctmn_1378_CDR1 ) , 
    .A3 ( ctmn_1373_CDR1 ) , .Y ( ctmn_305 ) ) ;
AO221X1_HVT ctmi_1737 ( .A1 ( ctmn_1244 ) , .A2 ( mem_12_[15] ) , 
    .A3 ( ctmn_1245 ) , .A4 ( mem_3_[15] ) , .A5 ( ctmn_1383 ) , 
    .Y ( ctmn_1384 ) ) ;
AO221X1_HVT ctmi_1738 ( .A1 ( ctmn_1246 ) , .A2 ( mem_15_[15] ) , 
    .A3 ( ctmn_1248 ) , .A4 ( mem_1_[15] ) , .A5 ( ctmn_1382 ) , 
    .Y ( ctmn_1383 ) ) ;
AO221X1_HVT ctmi_1739 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[15] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[15] ) , .A5 ( ctmn_1381 ) , 
    .Y ( ctmn_1382 ) ) ;
AO22X1_HVT ctmi_1740 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[15] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[15] ) , .Y ( ctmn_1381 ) ) ;
AO222X1_HVT ctmi_1741 ( .A1 ( ctmn_1258 ) , .A2 ( mem_7_[15] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[15] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[15] ) , .Y ( ctmn_1385 ) ) ;
SDFFX1_HVT mem_reg_0__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[15] ) ) ;
AO222X1_HVT ctmi_1629 ( .A1 ( ctmn_1260 ) , .A2 ( mem_0_[1] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[1] ) , .A5 ( ctmn_1258 ) , 
    .A6 ( mem_7_[1] ) , .Y ( ctmn_1287 ) ) ;
AO222X1_HVT ctmi_1547 ( .A1 ( mem_11_[0] ) , .A2 ( ctmn_1240 ) , 
    .A3 ( mem_5_[0] ) , .A4 ( ctmn_1236 ) , .A5 ( mem_2_[0] ) , 
    .A6 ( ctmn_1231 ) , .Y ( ctmn_1241 ) ) ;
INVX0_HVT ctmi_810 ( .A ( N32 ) , .Y ( clkgt_enable_net_1 ) ) ;
AND2X4_HVT ctmi_1548 ( .A1 ( ctmn_1228 ) , .A2 ( phfnn_494 ) , 
    .Y ( ctmn_1231 ) ) ;
AND2X1_HVT ctmi_1549 ( .A1 ( ctmn_1226 ) , .A2 ( ctmn_1227 ) , 
    .Y ( ctmn_1228 ) ) ;
OR3X1_HVT ctmi_683 ( .A1 ( ctmn_1384 ) , .A2 ( ctmn_1385 ) , 
    .A3 ( ctmn_1380 ) , .Y ( ctmn_304 ) ) ;
INVX0_HVT ctmi_30 ( .A ( ctmn_1222 ) , .Y ( empty ) ) ;
NAND2X0_HVT ctmi_1552 ( .A1 ( rd_ptr[1] ) , .A2 ( N32 ) , .Y ( ctmn_1229 ) ) ;
SDFFX1_HVT mem_reg_0__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[14] ) ) ;
NOR4X1_HVT ctmi_1534 ( .A1 ( count[1] ) , .A2 ( count[0] ) , 
    .A3 ( count[3] ) , .A4 ( count[2] ) , .Y ( ctmn_1220 ) ) ;
INVX0_HVT ctmi_31 ( .A ( ctmn_1223 ) , .Y ( full ) ) ;
INVX0_HVT phfnr_buf_1006 ( .A ( ctmn_1389 ) , .Y ( phfnn_499 ) ) ;
AND3X4_HVT ctmi_1570 ( .A1 ( rd_ptr[3] ) , .A2 ( rd_ptr[2] ) , 
    .A3 ( phfnn_495 ) , .Y ( ctmn_1246 ) ) ;
AND2X4_HVT ctmi_1554 ( .A1 ( ctmn_1232 ) , .A2 ( phfnn_497 ) , 
    .Y ( ctmn_1236 ) ) ;
AND2X1_HVT ctmi_1555 ( .A1 ( ctmn_1226 ) , .A2 ( rd_ptr[2] ) , 
    .Y ( ctmn_1232 ) ) ;
NAND2X0_HVT ctmi_1556 ( .A1 ( rd_ptr[0] ) , .A2 ( ctmn_1233 ) , 
    .Y ( ctmn_1234 ) ) ;
CGLPPRX2_HVT clock_gate_wr_ptr_reg_18 ( .SE ( 1'b0 ) , 
    .EN ( clkgt_enable_net_3 ) , .CLK ( clk_clock_gate_wr_ptr_reg ) , 
    .GCLK ( clk_clock_gate_wr_ptr_reg_clock_gate_wr_ptr_reg_18 ) ) ;
INVX0_HVT ctmi_811 ( .A ( N27 ) , .Y ( clkgt_enable_net_3 ) ) ;
AND2X4_HVT ctmi_1559 ( .A1 ( phfnn_495 ) , .A2 ( ctmn_1239 ) , 
    .Y ( ctmn_1240 ) ) ;
NAND2X0_HVT ctmi_1560 ( .A1 ( rd_ptr[0] ) , .A2 ( rd_ptr[1] ) , 
    .Y ( ctmn_1237 ) ) ;
AND2X1_HVT ctmi_1562 ( .A1 ( ctmn_1227 ) , .A2 ( rd_ptr[3] ) , 
    .Y ( ctmn_1239 ) ) ;
AND3X4_HVT ctmi_1563 ( .A1 ( rd_ptr[3] ) , .A2 ( rd_ptr[2] ) , 
    .A3 ( phfnn_494 ) , .Y ( ctmn_1242 ) ) ;
AO221X1_HVT ctmi_1565 ( .A1 ( mem_12_[0] ) , .A2 ( ctmn_1244 ) , 
    .A3 ( mem_3_[0] ) , .A4 ( ctmn_1245 ) , .A5 ( ctmn_1255 ) , 
    .Y ( ctmn_1256 ) ) ;
AND3X4_HVT ctmi_1566 ( .A1 ( rd_ptr[3] ) , .A2 ( rd_ptr[2] ) , 
    .A3 ( ctmn_1243 ) , .Y ( ctmn_1244 ) ) ;
AND2X1_HVT ctmi_1567 ( .A1 ( N32 ) , .A2 ( ctmn_1233 ) , .Y ( ctmn_1243 ) ) ;
AND2X4_HVT ctmi_1568 ( .A1 ( phfnn_495 ) , .A2 ( ctmn_1228 ) , 
    .Y ( ctmn_1245 ) ) ;
AO221X1_HVT ctmi_1569 ( .A1 ( mem_15_[0] ) , .A2 ( ctmn_1246 ) , 
    .A3 ( mem_1_[0] ) , .A4 ( ctmn_1248 ) , .A5 ( ctmn_1254 ) , 
    .Y ( ctmn_1255 ) ) ;
AND2X4_HVT ctmi_1572 ( .A1 ( phfnn_497 ) , .A2 ( ctmn_1228 ) , 
    .Y ( ctmn_1248 ) ) ;
AO221X1_HVT ctmi_1573 ( .A1 ( mem_6_[0] ) , .A2 ( ctmn_1249 ) , 
    .A3 ( mem_8_[0] ) , .A4 ( ctmn_1250 ) , .A5 ( ctmn_1253 ) , 
    .Y ( ctmn_1254 ) ) ;
AND2X4_HVT ctmi_1574 ( .A1 ( ctmn_1232 ) , .A2 ( phfnn_494 ) , 
    .Y ( ctmn_1249 ) ) ;
AND2X4_HVT ctmi_1575 ( .A1 ( ctmn_1243 ) , .A2 ( ctmn_1239 ) , 
    .Y ( ctmn_1250 ) ) ;
AO22X1_HVT ctmi_1576 ( .A1 ( mem_10_[0] ) , .A2 ( ctmn_1251 ) , 
    .A3 ( mem_13_[0] ) , .A4 ( ctmn_1252 ) , .Y ( ctmn_1253 ) ) ;
AND2X4_HVT ctmi_1577 ( .A1 ( ctmn_1239 ) , .A2 ( phfnn_494 ) , 
    .Y ( ctmn_1251 ) ) ;
AND3X4_HVT ctmi_1578 ( .A1 ( rd_ptr[3] ) , .A2 ( rd_ptr[2] ) , 
    .A3 ( phfnn_497 ) , .Y ( ctmn_1252 ) ) ;
AND2X4_HVT ctmi_1579 ( .A1 ( ctmn_1232 ) , .A2 ( ctmn_1243 ) , 
    .Y ( ctmn_1257 ) ) ;
AO222X1_HVT ctmi_1580 ( .A1 ( mem_7_[0] ) , .A2 ( ctmn_1258 ) , 
    .A3 ( mem_9_[0] ) , .A4 ( ctmn_1259 ) , .A5 ( mem_0_[0] ) , 
    .A6 ( ctmn_1260 ) , .Y ( ctmn_1261 ) ) ;
AND2X4_HVT ctmi_1581 ( .A1 ( ctmn_1232 ) , .A2 ( phfnn_495 ) , 
    .Y ( ctmn_1258 ) ) ;
AND2X4_HVT ctmi_1582 ( .A1 ( phfnn_497 ) , .A2 ( ctmn_1239 ) , 
    .Y ( ctmn_1259 ) ) ;
AND2X4_HVT ctmi_1583 ( .A1 ( ctmn_1243 ) , .A2 ( ctmn_1228 ) , 
    .Y ( ctmn_1260 ) ) ;
endmodule


module fifo_sync_WIDTH16_DEPTH16_2 ( clk , rst_n , wr_en , din , rd_en , 
    dout , full , empty , ctmn_1222 , HFSNET_2 ) ;
input  clk ;
input  rst_n ;
input  wr_en ;
input  [15:0] din ;
input  rd_en ;
output [15:0] dout ;
output full ;
output empty ;
output ctmn_1222 ;
input  HFSNET_2 ;

wire [15:0] mem_0_ ;
wire [15:0] mem_1_ ;
wire [15:0] mem_2_ ;
wire [15:0] mem_3_ ;
wire [15:0] mem_4_ ;
wire [15:0] mem_5_ ;
wire [15:0] mem_6_ ;
wire [15:0] mem_7_ ;
wire [15:0] mem_8_ ;
wire [15:0] mem_9_ ;
wire [15:0] mem_10_ ;
wire [15:0] mem_11_ ;
wire [15:0] mem_12_ ;
wire [15:0] mem_13_ ;
wire [15:0] mem_14_ ;
wire [15:0] mem_15_ ;
wire [3:0] wr_ptr ;
wire [3:0] rd_ptr ;
wire [4:0] count ;

AO22X1_HVT ctmi_1628 ( .A1 ( mem_10_[1] ) , .A2 ( ctmn_1251 ) , 
    .A3 ( mem_13_[1] ) , .A4 ( ctmn_1252 ) , .Y ( ctmn_1283 ) ) ;
SDFFX1_HVT mem_reg_0__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[13] ) ) ;
SDFFX1_HVT mem_reg_0__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[12] ) ) ;
SDFFX1_HVT mem_reg_0__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[11] ) ) ;
SDFFX1_HVT mem_reg_0__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[10] ) ) ;
SDFFX1_HVT mem_reg_0__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[9] ) ) ;
SDFFX1_HVT mem_reg_0__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[8] ) ) ;
SDFFX1_HVT mem_reg_0__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[7] ) ) ;
SDFFX1_HVT mem_reg_0__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[6] ) ) ;
SDFFX1_HVT mem_reg_0__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[5] ) ) ;
SDFFX1_HVT mem_reg_0__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[4] ) ) ;
SDFFX1_HVT mem_reg_0__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[3] ) ) ;
SDFFX1_HVT mem_reg_0__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[2] ) ) ;
SDFFX1_HVT mem_reg_0__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[1] ) ) ;
SDFFX1_HVT mem_reg_0__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[0] ) ) ;
SDFFX1_HVT mem_reg_1__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[15] ) ) ;
SDFFX1_HVT mem_reg_1__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[14] ) ) ;
SDFFX1_HVT mem_reg_1__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[13] ) ) ;
SDFFX1_HVT mem_reg_1__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[12] ) ) ;
SDFFX1_HVT mem_reg_1__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[11] ) ) ;
SDFFX1_HVT mem_reg_1__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[10] ) ) ;
SDFFX1_HVT mem_reg_1__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[9] ) ) ;
SDFFX1_HVT mem_reg_1__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[8] ) ) ;
SDFFX1_HVT mem_reg_1__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[7] ) ) ;
SDFFX1_HVT mem_reg_1__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[6] ) ) ;
SDFFX1_HVT mem_reg_1__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[5] ) ) ;
SDFFX1_HVT mem_reg_1__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[4] ) ) ;
SDFFX1_HVT mem_reg_1__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[3] ) ) ;
SDFFX1_HVT mem_reg_1__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[2] ) ) ;
SDFFX1_HVT mem_reg_1__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[1] ) ) ;
SDFFX1_HVT mem_reg_1__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[0] ) ) ;
SDFFX1_HVT mem_reg_2__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[15] ) ) ;
SDFFX1_HVT mem_reg_2__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[14] ) ) ;
SDFFX1_HVT mem_reg_2__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[13] ) ) ;
SDFFX1_HVT mem_reg_2__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[12] ) ) ;
SDFFX1_HVT mem_reg_2__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[11] ) ) ;
SDFFX1_HVT mem_reg_2__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[10] ) ) ;
SDFFX1_HVT mem_reg_2__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[9] ) ) ;
SDFFX1_HVT mem_reg_2__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[8] ) ) ;
SDFFX1_HVT mem_reg_2__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[7] ) ) ;
SDFFX1_HVT mem_reg_2__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[6] ) ) ;
SDFFX1_HVT mem_reg_2__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[5] ) ) ;
SDFFX1_HVT mem_reg_2__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[4] ) ) ;
SDFFX1_HVT mem_reg_2__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[3] ) ) ;
SDFFX1_HVT mem_reg_2__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[2] ) ) ;
SDFFX1_HVT mem_reg_2__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[1] ) ) ;
SDFFX1_HVT mem_reg_2__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[0] ) ) ;
SDFFX1_HVT mem_reg_3__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[15] ) ) ;
SDFFX1_HVT mem_reg_3__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[14] ) ) ;
SDFFX1_HVT mem_reg_3__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[13] ) ) ;
SDFFX1_HVT mem_reg_3__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[12] ) ) ;
SDFFX1_HVT mem_reg_3__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[11] ) ) ;
SDFFX1_HVT mem_reg_3__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[10] ) ) ;
SDFFX1_HVT mem_reg_3__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[9] ) ) ;
SDFFX1_HVT mem_reg_3__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[8] ) ) ;
SDFFX1_HVT mem_reg_3__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[7] ) ) ;
SDFFX1_HVT mem_reg_3__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[6] ) ) ;
SDFFX1_HVT mem_reg_3__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[5] ) ) ;
SDFFX1_HVT mem_reg_3__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[4] ) ) ;
SDFFX1_HVT mem_reg_3__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[3] ) ) ;
SDFFX1_HVT mem_reg_3__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[2] ) ) ;
SDFFX1_HVT mem_reg_3__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[1] ) ) ;
SDFFX1_HVT mem_reg_3__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[0] ) ) ;
SDFFX1_HVT mem_reg_4__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[15] ) ) ;
SDFFX1_HVT mem_reg_4__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[14] ) ) ;
SDFFX1_HVT mem_reg_4__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[13] ) ) ;
SDFFX1_HVT mem_reg_4__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[12] ) ) ;
SDFFX1_HVT mem_reg_4__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[11] ) ) ;
SDFFX1_HVT mem_reg_4__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[10] ) ) ;
SDFFX1_HVT mem_reg_4__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[9] ) ) ;
SDFFX1_HVT mem_reg_4__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[8] ) ) ;
SDFFX1_HVT mem_reg_4__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[7] ) ) ;
SDFFX1_HVT mem_reg_4__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[6] ) ) ;
SDFFX1_HVT mem_reg_4__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[5] ) ) ;
SDFFX1_HVT mem_reg_4__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[4] ) ) ;
SDFFX1_HVT mem_reg_4__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[3] ) ) ;
SDFFX1_HVT mem_reg_4__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[2] ) ) ;
SDFFX1_HVT mem_reg_4__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[1] ) ) ;
SDFFX1_HVT mem_reg_4__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[0] ) ) ;
SDFFX1_HVT mem_reg_5__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[15] ) ) ;
SDFFX1_HVT mem_reg_5__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[14] ) ) ;
SDFFX1_HVT mem_reg_5__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[13] ) ) ;
SDFFX1_HVT mem_reg_5__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[12] ) ) ;
SDFFX1_HVT mem_reg_5__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[11] ) ) ;
SDFFX1_HVT mem_reg_5__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[10] ) ) ;
SDFFX1_HVT mem_reg_5__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[9] ) ) ;
SDFFX1_HVT mem_reg_5__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[8] ) ) ;
SDFFX1_HVT mem_reg_5__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[7] ) ) ;
SDFFX1_HVT mem_reg_5__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[6] ) ) ;
SDFFX1_HVT mem_reg_5__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[5] ) ) ;
SDFFX1_HVT mem_reg_5__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[4] ) ) ;
SDFFX1_HVT mem_reg_5__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[3] ) ) ;
SDFFX1_HVT mem_reg_5__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[2] ) ) ;
SDFFX1_HVT mem_reg_5__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[1] ) ) ;
SDFFX1_HVT mem_reg_5__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[0] ) ) ;
SDFFX1_HVT mem_reg_6__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[15] ) ) ;
SDFFX1_HVT mem_reg_6__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[14] ) ) ;
SDFFX1_HVT mem_reg_6__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[13] ) ) ;
SDFFX1_HVT mem_reg_6__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[12] ) ) ;
SDFFX1_HVT mem_reg_6__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[11] ) ) ;
SDFFX1_HVT mem_reg_6__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[10] ) ) ;
SDFFX1_HVT mem_reg_6__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[9] ) ) ;
SDFFX1_HVT mem_reg_6__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[8] ) ) ;
SDFFX1_HVT mem_reg_6__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[7] ) ) ;
SDFFX1_HVT mem_reg_6__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[6] ) ) ;
SDFFX1_HVT mem_reg_6__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[5] ) ) ;
SDFFX1_HVT mem_reg_6__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[4] ) ) ;
SDFFX1_HVT mem_reg_6__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[3] ) ) ;
SDFFX1_HVT mem_reg_6__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[2] ) ) ;
SDFFX1_HVT mem_reg_6__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[1] ) ) ;
SDFFX1_HVT mem_reg_6__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[0] ) ) ;
SDFFX1_HVT mem_reg_7__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[15] ) ) ;
SDFFX1_HVT mem_reg_7__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[14] ) ) ;
SDFFX1_HVT mem_reg_7__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[13] ) ) ;
SDFFX1_HVT mem_reg_7__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[12] ) ) ;
SDFFX1_HVT mem_reg_7__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[11] ) ) ;
SDFFX1_HVT mem_reg_7__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[10] ) ) ;
SDFFX1_HVT mem_reg_7__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[9] ) ) ;
SDFFX1_HVT mem_reg_7__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[8] ) ) ;
SDFFX1_HVT mem_reg_7__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[7] ) ) ;
SDFFX1_HVT mem_reg_7__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[6] ) ) ;
SDFFX1_HVT mem_reg_7__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[5] ) ) ;
SDFFX1_HVT mem_reg_7__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[4] ) ) ;
SDFFX1_HVT mem_reg_7__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[3] ) ) ;
SDFFX1_HVT mem_reg_7__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[2] ) ) ;
SDFFX1_HVT mem_reg_7__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[1] ) ) ;
SDFFX1_HVT mem_reg_7__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[0] ) ) ;
SDFFX1_HVT mem_reg_8__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[15] ) ) ;
SDFFX1_HVT mem_reg_8__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[14] ) ) ;
SDFFX1_HVT mem_reg_8__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[13] ) ) ;
SDFFX1_HVT mem_reg_8__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[12] ) ) ;
SDFFX1_HVT mem_reg_8__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[11] ) ) ;
SDFFX1_HVT mem_reg_8__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[10] ) ) ;
SDFFX1_HVT mem_reg_8__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[9] ) ) ;
SDFFX1_HVT mem_reg_8__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[8] ) ) ;
SDFFX1_HVT mem_reg_8__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[7] ) ) ;
SDFFX1_HVT mem_reg_8__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[6] ) ) ;
SDFFX1_HVT mem_reg_8__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[5] ) ) ;
SDFFX1_HVT mem_reg_8__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[4] ) ) ;
SDFFX1_HVT mem_reg_8__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[3] ) ) ;
SDFFX1_HVT mem_reg_8__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[2] ) ) ;
SDFFX1_HVT mem_reg_8__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[1] ) ) ;
SDFFX1_HVT mem_reg_8__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[0] ) ) ;
SDFFX1_HVT mem_reg_9__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[15] ) ) ;
SDFFX1_HVT mem_reg_9__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[14] ) ) ;
SDFFX1_HVT mem_reg_9__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[13] ) ) ;
SDFFX1_HVT mem_reg_9__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[12] ) ) ;
SDFFX1_HVT mem_reg_9__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[11] ) ) ;
SDFFX1_HVT mem_reg_9__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[10] ) ) ;
SDFFX1_HVT mem_reg_9__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[9] ) ) ;
SDFFX1_HVT mem_reg_9__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[8] ) ) ;
SDFFX1_HVT mem_reg_9__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[7] ) ) ;
SDFFX1_HVT mem_reg_9__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[6] ) ) ;
SDFFX1_HVT mem_reg_9__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[5] ) ) ;
SDFFX1_HVT mem_reg_9__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[4] ) ) ;
SDFFX1_HVT mem_reg_9__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[3] ) ) ;
SDFFX1_HVT mem_reg_9__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[2] ) ) ;
SDFFX1_HVT mem_reg_9__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[1] ) ) ;
SDFFX1_HVT mem_reg_9__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[0] ) ) ;
SDFFX1_HVT mem_reg_10__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[15] ) ) ;
SDFFX1_HVT mem_reg_10__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[14] ) ) ;
SDFFX1_HVT mem_reg_10__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[13] ) ) ;
SDFFX1_HVT mem_reg_10__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[12] ) ) ;
SDFFX1_HVT mem_reg_10__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[11] ) ) ;
SDFFX1_HVT mem_reg_10__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[10] ) ) ;
SDFFX1_HVT mem_reg_10__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[9] ) ) ;
SDFFX1_HVT mem_reg_10__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[8] ) ) ;
SDFFX1_HVT mem_reg_10__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[7] ) ) ;
SDFFX1_HVT mem_reg_10__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[6] ) ) ;
SDFFX1_HVT mem_reg_10__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[5] ) ) ;
SDFFX1_HVT mem_reg_10__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[4] ) ) ;
SDFFX1_HVT mem_reg_10__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[3] ) ) ;
SDFFX1_HVT mem_reg_10__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[2] ) ) ;
SDFFX1_HVT mem_reg_10__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[1] ) ) ;
SDFFX1_HVT mem_reg_10__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[0] ) ) ;
SDFFX1_HVT mem_reg_11__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[15] ) ) ;
SDFFX1_HVT mem_reg_11__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[14] ) ) ;
SDFFX1_HVT mem_reg_11__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[13] ) ) ;
SDFFX1_HVT mem_reg_11__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[12] ) ) ;
SDFFX1_HVT mem_reg_11__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[11] ) ) ;
SDFFX1_HVT mem_reg_11__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[10] ) ) ;
SDFFX1_HVT mem_reg_11__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[9] ) ) ;
SDFFX1_HVT mem_reg_11__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[8] ) ) ;
SDFFX1_HVT mem_reg_11__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[7] ) ) ;
SDFFX1_HVT mem_reg_11__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[6] ) ) ;
SDFFX1_HVT mem_reg_11__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[5] ) ) ;
SDFFX1_HVT mem_reg_11__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[4] ) ) ;
SDFFX1_HVT mem_reg_11__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[3] ) ) ;
SDFFX1_HVT mem_reg_11__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[2] ) ) ;
SDFFX1_HVT mem_reg_11__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[1] ) ) ;
SDFFX1_HVT mem_reg_11__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[0] ) ) ;
SDFFX1_HVT mem_reg_12__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[15] ) ) ;
SDFFX1_HVT mem_reg_12__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[14] ) ) ;
SDFFX1_HVT mem_reg_12__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[13] ) ) ;
SDFFX1_HVT mem_reg_12__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[12] ) ) ;
SDFFX1_HVT mem_reg_12__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[11] ) ) ;
SDFFX1_HVT mem_reg_12__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[10] ) ) ;
SDFFX1_HVT mem_reg_12__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[9] ) ) ;
SDFFX1_HVT mem_reg_12__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[8] ) ) ;
SDFFX1_HVT mem_reg_12__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[7] ) ) ;
SDFFX1_HVT mem_reg_12__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[6] ) ) ;
SDFFX1_HVT mem_reg_12__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[5] ) ) ;
SDFFX1_HVT mem_reg_12__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[4] ) ) ;
SDFFX1_HVT mem_reg_12__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[3] ) ) ;
SDFFX1_HVT mem_reg_12__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[2] ) ) ;
SDFFX1_HVT mem_reg_12__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[1] ) ) ;
SDFFX1_HVT mem_reg_12__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[0] ) ) ;
SDFFX1_HVT mem_reg_13__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[15] ) ) ;
SDFFX1_HVT mem_reg_13__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[14] ) ) ;
SDFFX1_HVT mem_reg_13__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[13] ) ) ;
SDFFX1_HVT mem_reg_13__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[12] ) ) ;
SDFFX1_HVT mem_reg_13__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[11] ) ) ;
SDFFX1_HVT mem_reg_13__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[10] ) ) ;
SDFFX1_HVT mem_reg_13__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[9] ) ) ;
SDFFX1_HVT mem_reg_13__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[8] ) ) ;
SDFFX1_HVT mem_reg_13__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[7] ) ) ;
SDFFX1_HVT mem_reg_13__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[6] ) ) ;
SDFFX1_HVT mem_reg_13__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[5] ) ) ;
SDFFX1_HVT mem_reg_13__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[4] ) ) ;
SDFFX1_HVT mem_reg_13__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[3] ) ) ;
SDFFX1_HVT mem_reg_13__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[2] ) ) ;
SDFFX1_HVT mem_reg_13__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[1] ) ) ;
SDFFX1_HVT mem_reg_13__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[0] ) ) ;
SDFFX1_HVT mem_reg_14__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[15] ) ) ;
SDFFX1_HVT mem_reg_14__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[14] ) ) ;
SDFFX1_HVT mem_reg_14__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[13] ) ) ;
SDFFX1_HVT mem_reg_14__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[12] ) ) ;
SDFFX1_HVT mem_reg_14__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[11] ) ) ;
SDFFX1_HVT mem_reg_14__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[10] ) ) ;
SDFFX1_HVT mem_reg_14__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[9] ) ) ;
SDFFX1_HVT mem_reg_14__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[8] ) ) ;
SDFFX1_HVT mem_reg_14__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[7] ) ) ;
SDFFX1_HVT mem_reg_14__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[6] ) ) ;
SDFFX1_HVT mem_reg_14__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[5] ) ) ;
SDFFX1_HVT mem_reg_14__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[4] ) ) ;
SDFFX1_HVT mem_reg_14__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[3] ) ) ;
SDFFX1_HVT mem_reg_14__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[2] ) ) ;
SDFFX1_HVT mem_reg_14__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[1] ) ) ;
SDFFX1_HVT mem_reg_14__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[0] ) ) ;
SDFFX1_HVT mem_reg_15__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[15] ) ) ;
SDFFX1_HVT mem_reg_15__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[14] ) ) ;
SDFFX1_HVT mem_reg_15__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[13] ) ) ;
SDFFX1_HVT mem_reg_15__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[12] ) ) ;
SDFFX1_HVT mem_reg_15__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[11] ) ) ;
SDFFX1_HVT mem_reg_15__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[10] ) ) ;
SDFFX1_HVT mem_reg_15__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[9] ) ) ;
SDFFX1_HVT mem_reg_15__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[8] ) ) ;
SDFFX1_HVT mem_reg_15__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[7] ) ) ;
SDFFX1_HVT mem_reg_15__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[6] ) ) ;
SDFFX1_HVT mem_reg_15__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[5] ) ) ;
SDFFX1_HVT mem_reg_15__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[4] ) ) ;
SDFFX1_HVT mem_reg_15__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[3] ) ) ;
SDFFX1_HVT mem_reg_15__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[2] ) ) ;
SDFFX1_HVT mem_reg_15__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[1] ) ) ;
SDFFX1_HVT mem_reg_15__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[0] ) ) ;
NAND2X0_HVT ctmi_1537 ( .A1 ( count[4] ) , .A2 ( ctmn_1220 ) , 
    .Y ( ctmn_1223 ) ) ;
SDFFARX1_HVT wr_ptr_reg_1_ ( .D ( N26 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_wr_ptr_reg_clock_gate_wr_ptr_reg_18 ) , 
    .RSTB ( rst_n ) , .Q ( wr_ptr[1] ) , .QN ( ctmn_1268 ) ) ;
SDFFARX1_HVT wr_ptr_reg_0_ ( .D ( N27 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_wr_ptr_reg ) , .RSTB ( rst_n ) , .Q ( wr_ptr[0] ) , 
    .QN ( N27 ) ) ;
SDFFARX1_HVT rd_ptr_reg_3_ ( .D ( N29 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_rd_ptr_reg_clock_gate_rd_ptr_reg_17 ) , 
    .RSTB ( rst_n ) , .Q ( rd_ptr[3] ) , .QN ( ctmn_1226 ) ) ;
SDFFARX1_HVT rd_ptr_reg_2_ ( .D ( N30 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_rd_ptr_reg_clock_gate_rd_ptr_reg_17 ) , 
    .RSTB ( rst_n ) , .Q ( rd_ptr[2] ) , .QN ( ctmn_1227 ) ) ;
SDFFARX1_HVT rd_ptr_reg_1_ ( .D ( N31 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_rd_ptr_reg_clock_gate_rd_ptr_reg_17 ) , 
    .RSTB ( rst_n ) , .Q ( rd_ptr[1] ) , .QN ( ctmn_1233 ) ) ;
SDFFARX1_HVT rd_ptr_reg_0_ ( .D ( N32 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_rd_ptr_reg ) , .RSTB ( rst_n ) , .Q ( rd_ptr[0] ) , 
    .QN ( N32 ) ) ;
SDFFARX1_HVT count_reg_4_ ( .D ( clkgt_nextstate_net_9 ) , .SI ( 1'b0 ) , 
    .SE ( 1'b0 ) , .CLK ( clk_clock_gate_count_reg ) , .RSTB ( rst_n ) , 
    .Q ( count[4] ) , .QN ( ctmn_1221 ) ) ;
SDFFARX1_HVT count_reg_3_ ( .D ( clkgt_nextstate_net_7 ) , .SI ( 1'b0 ) , 
    .SE ( 1'b0 ) , .CLK ( clk_clock_gate_count_reg_clock_gate_count_reg_16 ) , 
    .RSTB ( HFSNET_2 ) , .Q ( count[3] ) ) ;
SDFFARX1_HVT count_reg_2_ ( .D ( clkgt_nextstate_net_5 ) , .SI ( 1'b0 ) , 
    .SE ( 1'b0 ) , .CLK ( clk_clock_gate_count_reg_clock_gate_count_reg_16 ) , 
    .RSTB ( HFSNET_2 ) , .Q ( count[2] ) ) ;
SDFFARX1_HVT count_reg_1_ ( .D ( clkgt_nextstate_net_3 ) , .SI ( 1'b0 ) , 
    .SE ( 1'b0 ) , .CLK ( clk_clock_gate_count_reg_clock_gate_count_reg_16 ) , 
    .RSTB ( HFSNET_2 ) , .Q ( count[1] ) ) ;
SDFFARX1_HVT count_reg_0_ ( .D ( clkgt_nextstate_net_0 ) , .SI ( 1'b0 ) , 
    .SE ( 1'b0 ) , .CLK ( clk_clock_gate_count_reg_clock_gate_count_reg_16 ) , 
    .RSTB ( rst_n ) , .Q ( count[0] ) , .QN ( clkgt_nextstate_net_0 ) ) ;
SDFFARX1_HVT wr_ptr_reg_3_ ( .D ( N24 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_wr_ptr_reg_clock_gate_wr_ptr_reg_18 ) , 
    .RSTB ( rst_n ) , .Q ( wr_ptr[3] ) , .QN ( ctmn_1275 ) ) ;
SDFFARX1_HVT wr_ptr_reg_2_ ( .D ( N25 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_wr_ptr_reg_clock_gate_wr_ptr_reg_18 ) , 
    .RSTB ( rst_n ) , .Q ( wr_ptr[2] ) , .QN ( ctmn_1273 ) ) ;
AND2X1_HVT ctmi_1539 ( .A1 ( ctmn_1223 ) , .A2 ( wr_en ) , .Y ( N23 ) ) ;
NAND2X0_RVT ctmi_1540 ( .A1 ( rd_en ) , .A2 ( empty ) , .Y ( ctmn_1224 ) ) ;
OR2X1_HVT ctmi_1542 ( .A1 ( N23 ) , .A2 ( N28 ) , .Y ( clkgt_enable_net_0 ) ) ;
CGLPPRX2_HVT clock_gate_rd_ptr_reg_17 ( .SE ( 1'b0 ) , 
    .EN ( clkgt_enable_net_1 ) , .CLK ( clk_clock_gate_rd_ptr_reg ) , 
    .GCLK ( clk_clock_gate_rd_ptr_reg_clock_gate_rd_ptr_reg_17 ) ) ;
NAND2X0_HVT ctmi_1544 ( .A1 ( N23 ) , .A2 ( N28 ) , .Y ( ctmn_1225 ) ) ;
AND3X1_HVT ctmi_346 ( .A1 ( count[1] ) , .A2 ( count[0] ) , 
    .A3 ( ctmn_1224 ) , .Y ( ctmn_1389 ) ) ;
CGLPPRX2_HVT clock_gate_count_reg_16 ( .SE ( 1'b0 ) , .EN ( ctmn_1225 ) , 
    .CLK ( clk_clock_gate_count_reg ) , 
    .GCLK ( clk_clock_gate_count_reg_clock_gate_count_reg_16 ) ) ;
NAND2X0_HVT ctmi_1748 ( .A1 ( ctmn_1265 ) , .A2 ( ctmn_1269 ) , .Y ( N26 ) ) ;
OA21X1_HVT ctmi_1742 ( .A1 ( wr_ptr[2] ) , .A2 ( ctmn_1272 ) , 
    .A3 ( ctmn_1263 ) , .Y ( N25 ) ) ;
AO21X1_HVT ctmi_1743 ( .A1 ( ctmn_1387 ) , .A2 ( phfnn_490 ) , 
    .A3 ( phfnn_491 ) , .Y ( clkgt_nextstate_net_3 ) ) ;
INVX0_HVT phfnr_buf_998 ( .A ( ctmn_1278 ) , .Y ( phfnn_491 ) ) ;
AO22X1_HVT ctmi_1750 ( .A1 ( ctmn_1275 ) , .A2 ( phfnn_484 ) , 
    .A3 ( wr_ptr[3] ) , .A4 ( ctmn_1263 ) , .Y ( N24 ) ) ;
AO22X1_HVT ctmi_1749 ( .A1 ( ctmn_1227 ) , .A2 ( phfnn_486 ) , 
    .A3 ( rd_ptr[2] ) , .A4 ( ctmn_1237 ) , .Y ( N30 ) ) ;
AND4X1_HVT ctmi_1585 ( .A1 ( N23 ) , .A2 ( rst_n ) , .A3 ( wr_ptr[3] ) , 
    .A4 ( phfnn_484 ) , .Y ( N21 ) ) ;
AO21X1_HVT ctmi_1747 ( .A1 ( rd_ptr[3] ) , .A2 ( HFSNET_0 ) , 
    .A3 ( ctmn_1258 ) , .Y ( N29 ) ) ;
OA222X1_HVT ctmi_1744 ( .A1 ( count[1] ) , .A2 ( count[0] ) , 
    .A3 ( count[1] ) , .A4 ( ctmn_1224 ) , .A5 ( count[0] ) , .A6 ( wr_en ) , 
    .Y ( ctmn_1387 ) ) ;
INVX0_HVT phfnr_buf_991 ( .A ( ctmn_1263 ) , .Y ( phfnn_484 ) ) ;
NAND3X0_HVT ctmi_1586 ( .A1 ( wr_ptr[0] ) , .A2 ( wr_ptr[1] ) , 
    .A3 ( wr_ptr[2] ) , .Y ( ctmn_1263 ) ) ;
NAND2X0_HVT ctmi_1746 ( .A1 ( ctmn_1234 ) , .A2 ( ctmn_1229 ) , .Y ( N31 ) ) ;
OAI22X1_HVT ctmi_1751 ( .A1 ( count[4] ) , .A2 ( ctmn_1390 ) , 
    .A3 ( ctmn_1391 ) , .A4 ( ctmn_1220 ) , .Y ( clkgt_nextstate_net_9 ) ) ;
INVX0_HVT phfnr_buf_990 ( .A ( ctmn_1265 ) , .Y ( phfnn_483 ) ) ;
NAND3X0_HVT ctmi_1752 ( .A1 ( count[3] ) , .A2 ( count[2] ) , 
    .A3 ( ctmn_1389 ) , .Y ( ctmn_1390 ) ) ;
INVX0_HVT phfnr_buf_992 ( .A ( ctmn_1229 ) , .Y ( phfnn_485 ) ) ;
NAND2X0_HVT ctmi_1754 ( .A1 ( count[4] ) , .A2 ( ctmn_1390 ) , 
    .Y ( ctmn_1391 ) ) ;
AND2X1_HVT ctmi_1588 ( .A1 ( phfnn_483 ) , .A2 ( ctmn_1267 ) , .Y ( N18 ) ) ;
NAND2X0_HVT ctmi_1589 ( .A1 ( wr_ptr[1] ) , .A2 ( N27 ) , .Y ( ctmn_1265 ) ) ;
INVX0_HVT phfnr_buf_993 ( .A ( ctmn_1237 ) , .Y ( phfnn_486 ) ) ;
AND4X1_HVT ctmi_1591 ( .A1 ( N23 ) , .A2 ( wr_ptr[2] ) , .A3 ( rst_n ) , 
    .A4 ( wr_ptr[3] ) , .Y ( ctmn_1267 ) ) ;
AND2X1_HVT ctmi_1592 ( .A1 ( ctmn_1267 ) , .A2 ( phfnn_487 ) , .Y ( N17 ) ) ;
NAND2X0_HVT ctmi_1593 ( .A1 ( wr_ptr[0] ) , .A2 ( ctmn_1268 ) , 
    .Y ( ctmn_1269 ) ) ;
INVX0_HVT phfnr_buf_994 ( .A ( ctmn_1269 ) , .Y ( phfnn_487 ) ) ;
INVX0_HVT phfnr_buf_995 ( .A ( ctmn_1234 ) , .Y ( phfnn_488 ) ) ;
AND2X1_HVT ctmi_1596 ( .A1 ( ctmn_1267 ) , .A2 ( ctmn_1271 ) , .Y ( N16 ) ) ;
AND2X1_HVT ctmi_1597 ( .A1 ( N27 ) , .A2 ( ctmn_1268 ) , .Y ( ctmn_1271 ) ) ;
AND2X1_HVT ctmi_1598 ( .A1 ( ctmn_1272 ) , .A2 ( ctmn_1274 ) , .Y ( N14 ) ) ;
AND2X1_HVT ctmi_1599 ( .A1 ( wr_ptr[0] ) , .A2 ( wr_ptr[1] ) , 
    .Y ( ctmn_1272 ) ) ;
AND4X1_HVT ctmi_1600 ( .A1 ( ctmn_1273 ) , .A2 ( N23 ) , .A3 ( rst_n ) , 
    .A4 ( wr_ptr[3] ) , .Y ( ctmn_1274 ) ) ;
XOR2X1_HVT ctmi_1616 ( .A1 ( ctmn_1280 ) , .A2 ( count[2] ) , 
    .Y ( clkgt_nextstate_net_5 ) ) ;
AND2X1_HVT ctmi_1605 ( .A1 ( ctmn_1272 ) , .A2 ( ctmn_1276 ) , .Y ( N10 ) ) ;
INVX0_HVT HFSINV_460_1045 ( .A ( ctmn_1246 ) , .Y ( HFSNET_0 ) ) ;
AND2X1_HVT ctmi_1602 ( .A1 ( phfnn_483 ) , .A2 ( ctmn_1274 ) , .Y ( N13 ) ) ;
AND2X1_HVT ctmi_1603 ( .A1 ( phfnn_487 ) , .A2 ( ctmn_1274 ) , .Y ( N12 ) ) ;
AND2X1_HVT ctmi_1604 ( .A1 ( ctmn_1271 ) , .A2 ( ctmn_1274 ) , .Y ( N11 ) ) ;
NAND2X0_HVT ctmi_1617 ( .A1 ( ctmn_1278 ) , .A2 ( phfnn_490 ) , 
    .Y ( ctmn_1280 ) ) ;
AND4X1_HVT ctmi_1606 ( .A1 ( ctmn_1275 ) , .A2 ( N23 ) , .A3 ( wr_ptr[2] ) , 
    .A4 ( rst_n ) , .Y ( ctmn_1276 ) ) ;
INVX0_HVT ctmi_28 ( .A ( ctmn_1224 ) , .Y ( N28 ) ) ;
AND2X1_HVT ctmi_1608 ( .A1 ( phfnn_483 ) , .A2 ( ctmn_1276 ) , .Y ( N9 ) ) ;
AND2X1_HVT ctmi_1609 ( .A1 ( phfnn_487 ) , .A2 ( ctmn_1276 ) , .Y ( N7 ) ) ;
AND2X1_HVT ctmi_1610 ( .A1 ( ctmn_1271 ) , .A2 ( ctmn_1276 ) , .Y ( N6 ) ) ;
AND2X1_HVT ctmi_1611 ( .A1 ( ctmn_1272 ) , .A2 ( ctmn_1277 ) , .Y ( N5 ) ) ;
AND4X1_HVT ctmi_1612 ( .A1 ( ctmn_1275 ) , .A2 ( ctmn_1273 ) , .A3 ( N23 ) , 
    .A4 ( rst_n ) , .Y ( ctmn_1277 ) ) ;
AND2X1_HVT ctmi_1613 ( .A1 ( phfnn_483 ) , .A2 ( ctmn_1277 ) , .Y ( N4 ) ) ;
AND2X1_HVT ctmi_1614 ( .A1 ( phfnn_487 ) , .A2 ( ctmn_1277 ) , .Y ( N3 ) ) ;
AND2X1_HVT ctmi_1615 ( .A1 ( ctmn_1271 ) , .A2 ( ctmn_1277 ) , .Y ( N2 ) ) ;
OR3X1_HVT ctmi_1618 ( .A1 ( count[1] ) , .A2 ( count[0] ) , .A3 ( N23 ) , 
    .Y ( ctmn_1278 ) ) ;
AO221X1_HVT ctmi_650 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[15] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[15] ) , .A5 ( ctmn_288 ) , 
    .Y ( dout[15] ) ) ;
XNOR2X1_HVT ctmi_1620 ( .A1 ( count[3] ) , .A2 ( ctmn_1281 ) , 
    .Y ( clkgt_nextstate_net_7 ) ) ;
MUX21X1_HVT ctmi_1621 ( .A1 ( ctmn_1278 ) , .A2 ( phfnn_490 ) , 
    .S0 ( count[2] ) , .Y ( ctmn_1281 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg ( .SE ( 1'b0 ) , .EN ( N2 ) , .CLK ( clk ) , 
    .GCLK ( clk_clock_gate_mem_reg ) ) ;
AO221X2_HVT ctmi_680 ( .A1 ( ctmn_1242 ) , .A2 ( mem_14_[0] ) , 
    .A3 ( ctmn_1257 ) , .A4 ( mem_4_[0] ) , .A5 ( ctmn_303_CDR1 ) , 
    .Y ( dout[0] ) ) ;
AO222X1_HVT ctmi_1623 ( .A1 ( ctmn_1231 ) , .A2 ( mem_2_[1] ) , 
    .A3 ( ctmn_1236 ) , .A4 ( mem_5_[1] ) , .A5 ( ctmn_1240 ) , 
    .A6 ( mem_11_[1] ) , .Y ( ctmn_1282 ) ) ;
OR3X1_HVT ctmi_681 ( .A1 ( ctmn_1256_CDR1 ) , .A2 ( ctmn_1261_CDR1 ) , 
    .A3 ( ctmn_1241_CDR1 ) , .Y ( ctmn_303_CDR1 ) ) ;
AO221X1_HVT ctmi_1625 ( .A1 ( ctmn_1244 ) , .A2 ( mem_12_[1] ) , 
    .A3 ( ctmn_1245 ) , .A4 ( mem_3_[1] ) , .A5 ( ctmn_1285 ) , 
    .Y ( ctmn_1286 ) ) ;
AO221X1_HVT ctmi_1626 ( .A1 ( ctmn_1246 ) , .A2 ( mem_15_[1] ) , 
    .A3 ( ctmn_1248 ) , .A4 ( mem_1_[1] ) , .A5 ( ctmn_1284 ) , 
    .Y ( ctmn_1285 ) ) ;
AO221X1_HVT ctmi_1627 ( .A1 ( mem_8_[1] ) , .A2 ( ctmn_1250 ) , 
    .A3 ( mem_6_[1] ) , .A4 ( ctmn_1249 ) , .A5 ( ctmn_1283 ) , 
    .Y ( ctmn_1284 ) ) ;
AO221X2_HVT ctmi_678 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[1] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[1] ) , .A5 ( ctmn_302 ) , 
    .Y ( dout[1] ) ) ;
AO222X1_HVT ctmi_1631 ( .A1 ( ctmn_1231 ) , .A2 ( mem_2_[2] ) , 
    .A3 ( ctmn_1236 ) , .A4 ( mem_5_[2] ) , .A5 ( ctmn_1240 ) , 
    .A6 ( mem_11_[2] ) , .Y ( ctmn_1289 ) ) ;
OR3X1_HVT ctmi_679 ( .A1 ( ctmn_1286 ) , .A2 ( ctmn_1287 ) , 
    .A3 ( ctmn_1282 ) , .Y ( ctmn_302 ) ) ;
AO221X1_HVT ctmi_1633 ( .A1 ( ctmn_1244 ) , .A2 ( mem_12_[2] ) , 
    .A3 ( ctmn_1245 ) , .A4 ( mem_3_[2] ) , .A5 ( ctmn_1292 ) , 
    .Y ( ctmn_1293 ) ) ;
AO221X1_HVT ctmi_1634 ( .A1 ( ctmn_1246 ) , .A2 ( mem_15_[2] ) , 
    .A3 ( ctmn_1248 ) , .A4 ( mem_1_[2] ) , .A5 ( ctmn_1291 ) , 
    .Y ( ctmn_1292 ) ) ;
AO221X1_HVT ctmi_1635 ( .A1 ( ctmn_1250 ) , .A2 ( mem_8_[2] ) , 
    .A3 ( ctmn_1249 ) , .A4 ( mem_6_[2] ) , .A5 ( ctmn_1290 ) , 
    .Y ( ctmn_1291 ) ) ;
AO22X1_HVT ctmi_1636 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[2] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[2] ) , .Y ( ctmn_1290 ) ) ;
AO222X1_HVT ctmi_1637 ( .A1 ( ctmn_1258 ) , .A2 ( mem_7_[2] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[2] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[2] ) , .Y ( ctmn_1294 ) ) ;
AO221X2_HVT ctmi_676 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[2] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[2] ) , .A5 ( ctmn_301 ) , 
    .Y ( dout[2] ) ) ;
AO222X1_HVT ctmi_1639 ( .A1 ( ctmn_1231 ) , .A2 ( mem_2_[3] ) , 
    .A3 ( ctmn_1240 ) , .A4 ( mem_11_[3] ) , .A5 ( ctmn_1236 ) , 
    .A6 ( mem_5_[3] ) , .Y ( ctmn_1296_CDR1 ) ) ;
OR3X1_HVT ctmi_677 ( .A1 ( ctmn_1293 ) , .A2 ( ctmn_1294 ) , 
    .A3 ( ctmn_1289 ) , .Y ( ctmn_301 ) ) ;
AO221X1_HVT ctmi_1641 ( .A1 ( ctmn_1244 ) , .A2 ( mem_12_[3] ) , 
    .A3 ( ctmn_1245 ) , .A4 ( mem_3_[3] ) , .A5 ( ctmn_1299_CDR1 ) , 
    .Y ( ctmn_1300_CDR1 ) ) ;
AO221X1_HVT ctmi_1642 ( .A1 ( ctmn_1248 ) , .A2 ( mem_1_[3] ) , 
    .A3 ( ctmn_1246 ) , .A4 ( mem_15_[3] ) , .A5 ( ctmn_1298 ) , 
    .Y ( ctmn_1299_CDR1 ) ) ;
AO221X1_HVT ctmi_1643 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[3] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[3] ) , .A5 ( ctmn_1297 ) , 
    .Y ( ctmn_1298 ) ) ;
AO22X1_HVT ctmi_1644 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[3] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[3] ) , .Y ( ctmn_1297 ) ) ;
AO222X1_HVT ctmi_1645 ( .A1 ( ctmn_1258 ) , .A2 ( mem_7_[3] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[3] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[3] ) , .Y ( ctmn_1301 ) ) ;
AO221X2_HVT ctmi_674 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[3] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[3] ) , .A5 ( ctmn_300 ) , 
    .Y ( dout[3] ) ) ;
AO222X1_HVT ctmi_1647 ( .A1 ( ctmn_1231 ) , .A2 ( mem_2_[4] ) , 
    .A3 ( ctmn_1236 ) , .A4 ( mem_5_[4] ) , .A5 ( ctmn_1240 ) , 
    .A6 ( mem_11_[4] ) , .Y ( ctmn_1303 ) ) ;
OR3X1_HVT ctmi_675 ( .A1 ( ctmn_1300_CDR1 ) , .A2 ( ctmn_1301 ) , 
    .A3 ( ctmn_1296_CDR1 ) , .Y ( ctmn_300 ) ) ;
AO221X1_HVT ctmi_1649 ( .A1 ( ctmn_1244 ) , .A2 ( mem_12_[4] ) , 
    .A3 ( ctmn_1245 ) , .A4 ( mem_3_[4] ) , .A5 ( ctmn_1306 ) , 
    .Y ( ctmn_1307 ) ) ;
AO221X1_HVT ctmi_1650 ( .A1 ( ctmn_1248 ) , .A2 ( mem_1_[4] ) , 
    .A3 ( ctmn_1246 ) , .A4 ( mem_15_[4] ) , .A5 ( ctmn_1305 ) , 
    .Y ( ctmn_1306 ) ) ;
AO221X1_HVT ctmi_1651 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[4] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[4] ) , .A5 ( ctmn_1304 ) , 
    .Y ( ctmn_1305 ) ) ;
AO22X1_HVT ctmi_1652 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[4] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[4] ) , .Y ( ctmn_1304 ) ) ;
AO222X1_HVT ctmi_1653 ( .A1 ( ctmn_1258 ) , .A2 ( mem_7_[4] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[4] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[4] ) , .Y ( ctmn_1308 ) ) ;
AO221X2_HVT ctmi_672 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[4] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[4] ) , .A5 ( ctmn_299 ) , 
    .Y ( dout[4] ) ) ;
AO222X1_HVT ctmi_1655 ( .A1 ( ctmn_1236 ) , .A2 ( mem_5_[5] ) , 
    .A3 ( ctmn_1231 ) , .A4 ( mem_2_[5] ) , .A5 ( ctmn_1240 ) , 
    .A6 ( mem_11_[5] ) , .Y ( ctmn_1310_CDR1 ) ) ;
CGLPPRX2_HVT clock_gate_count_reg ( .SE ( 1'b0 ) , 
    .EN ( clkgt_enable_net_0 ) , .CLK ( clk ) , 
    .GCLK ( clk_clock_gate_count_reg ) ) ;
OR3X1_HVT ctmi_673 ( .A1 ( ctmn_1307 ) , .A2 ( ctmn_1308 ) , 
    .A3 ( ctmn_1303 ) , .Y ( ctmn_299 ) ) ;
AO221X1_HVT ctmi_1657 ( .A1 ( ctmn_1244 ) , .A2 ( mem_12_[5] ) , 
    .A3 ( ctmn_1245 ) , .A4 ( mem_3_[5] ) , .A5 ( ctmn_1313 ) , 
    .Y ( ctmn_1314 ) ) ;
AO221X1_HVT ctmi_1658 ( .A1 ( ctmn_1246 ) , .A2 ( mem_15_[5] ) , 
    .A3 ( ctmn_1248 ) , .A4 ( mem_1_[5] ) , .A5 ( ctmn_1312 ) , 
    .Y ( ctmn_1313 ) ) ;
AO221X1_HVT ctmi_1659 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[5] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[5] ) , .A5 ( ctmn_1311 ) , 
    .Y ( ctmn_1312 ) ) ;
AO22X1_HVT ctmi_1660 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[5] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[5] ) , .Y ( ctmn_1311 ) ) ;
AO222X1_HVT ctmi_1661 ( .A1 ( ctmn_1259 ) , .A2 ( mem_9_[5] ) , 
    .A3 ( ctmn_1258 ) , .A4 ( mem_7_[5] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[5] ) , .Y ( ctmn_1315_CDR1 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_1 ( .SE ( 1'b0 ) , .EN ( N13 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_1 ) ) ;
AO221X2_HVT ctmi_670 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[5] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[5] ) , .A5 ( ctmn_298 ) , 
    .Y ( dout[5] ) ) ;
AO222X1_HVT ctmi_1663 ( .A1 ( ctmn_1236 ) , .A2 ( mem_5_[6] ) , 
    .A3 ( ctmn_1231 ) , .A4 ( mem_2_[6] ) , .A5 ( ctmn_1240 ) , 
    .A6 ( mem_11_[6] ) , .Y ( ctmn_1317 ) ) ;
OR3X1_HVT ctmi_671 ( .A1 ( ctmn_1314 ) , .A2 ( ctmn_1315_CDR1 ) , 
    .A3 ( ctmn_1310_CDR1 ) , .Y ( ctmn_298 ) ) ;
AO221X1_HVT ctmi_1665 ( .A1 ( ctmn_1244 ) , .A2 ( mem_12_[6] ) , 
    .A3 ( ctmn_1245 ) , .A4 ( mem_3_[6] ) , .A5 ( ctmn_1320 ) , 
    .Y ( ctmn_1321 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_7 ( .SE ( 1'b0 ) , .EN ( N3 ) , .CLK ( clk ) , 
    .GCLK ( clk_clock_gate_mem_reg_7 ) ) ;
AO221X1_HVT ctmi_1666 ( .A1 ( ctmn_1246 ) , .A2 ( mem_15_[6] ) , 
    .A3 ( ctmn_1248 ) , .A4 ( mem_1_[6] ) , .A5 ( ctmn_1319 ) , 
    .Y ( ctmn_1320 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_8 ( .SE ( 1'b0 ) , .EN ( N4 ) , .CLK ( clk ) , 
    .GCLK ( clk_clock_gate_mem_reg_8 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_4 ( .SE ( 1'b0 ) , .EN ( N17 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_4 ) ) ;
AO221X1_HVT ctmi_1667 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[6] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[6] ) , .A5 ( ctmn_1318 ) , 
    .Y ( ctmn_1319 ) ) ;
AO22X1_HVT ctmi_1668 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[6] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[6] ) , .Y ( ctmn_1318 ) ) ;
AO222X1_HVT ctmi_1669 ( .A1 ( ctmn_1258 ) , .A2 ( mem_7_[6] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[6] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[6] ) , .Y ( ctmn_1322 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_13 ( .SE ( 1'b0 ) , .EN ( N10 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_13 ) ) ;
AO221X2_HVT ctmi_668 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[6] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[6] ) , .A5 ( ctmn_297 ) , 
    .Y ( dout[6] ) ) ;
AO222X1_HVT ctmi_1671 ( .A1 ( ctmn_1240 ) , .A2 ( mem_11_[7] ) , 
    .A3 ( ctmn_1236 ) , .A4 ( mem_5_[7] ) , .A5 ( ctmn_1231 ) , 
    .A6 ( mem_2_[7] ) , .Y ( ctmn_1324_CDR1 ) ) ;
OR3X1_HVT ctmi_669 ( .A1 ( ctmn_1321 ) , .A2 ( ctmn_1322 ) , 
    .A3 ( ctmn_1317 ) , .Y ( ctmn_297 ) ) ;
AO221X1_HVT ctmi_1673 ( .A1 ( ctmn_1244 ) , .A2 ( mem_12_[7] ) , 
    .A3 ( ctmn_1245 ) , .A4 ( mem_3_[7] ) , .A5 ( ctmn_1327 ) , 
    .Y ( ctmn_1328 ) ) ;
AO221X1_HVT ctmi_1674 ( .A1 ( ctmn_1246 ) , .A2 ( mem_15_[7] ) , 
    .A3 ( ctmn_1248 ) , .A4 ( mem_1_[7] ) , .A5 ( ctmn_1326 ) , 
    .Y ( ctmn_1327 ) ) ;
AO221X1_HVT ctmi_1675 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[7] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[7] ) , .A5 ( ctmn_1325 ) , 
    .Y ( ctmn_1326 ) ) ;
AO22X1_HVT ctmi_1676 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[7] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[7] ) , .Y ( ctmn_1325 ) ) ;
AO222X1_HVT ctmi_1677 ( .A1 ( ctmn_1258 ) , .A2 ( mem_7_[7] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[7] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[7] ) , .Y ( ctmn_1329 ) ) ;
AO221X2_HVT ctmi_666 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[7] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[7] ) , .A5 ( ctmn_296_CDR1 ) , 
    .Y ( dout[7] ) ) ;
AO222X1_HVT ctmi_1679 ( .A1 ( ctmn_1236 ) , .A2 ( mem_5_[8] ) , 
    .A3 ( ctmn_1231 ) , .A4 ( mem_2_[8] ) , .A5 ( ctmn_1240 ) , 
    .A6 ( mem_11_[8] ) , .Y ( ctmn_1331_CDR1 ) ) ;
OR3X1_HVT ctmi_667 ( .A1 ( ctmn_1328 ) , .A2 ( ctmn_1329 ) , 
    .A3 ( ctmn_1324_CDR1 ) , .Y ( ctmn_296_CDR1 ) ) ;
AO221X1_HVT ctmi_1681 ( .A1 ( ctmn_1244 ) , .A2 ( mem_12_[8] ) , 
    .A3 ( ctmn_1245 ) , .A4 ( mem_3_[8] ) , .A5 ( ctmn_1334_CDR1 ) , 
    .Y ( ctmn_1335_CDR1 ) ) ;
AO221X1_HVT ctmi_1682 ( .A1 ( ctmn_1248 ) , .A2 ( mem_1_[8] ) , 
    .A3 ( ctmn_1246 ) , .A4 ( mem_15_[8] ) , .A5 ( ctmn_1333 ) , 
    .Y ( ctmn_1334_CDR1 ) ) ;
AO221X1_HVT ctmi_1683 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[8] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[8] ) , .A5 ( ctmn_1332 ) , 
    .Y ( ctmn_1333 ) ) ;
AO22X1_HVT ctmi_1684 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[8] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[8] ) , .Y ( ctmn_1332 ) ) ;
AO222X1_HVT ctmi_1685 ( .A1 ( ctmn_1258 ) , .A2 ( mem_7_[8] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[8] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[8] ) , .Y ( ctmn_1336_CDR1 ) ) ;
AO221X1_HVT ctmi_664 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[8] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[8] ) , .A5 ( ctmn_295 ) , 
    .Y ( dout[8] ) ) ;
AO222X1_HVT ctmi_1687 ( .A1 ( ctmn_1236 ) , .A2 ( mem_5_[9] ) , 
    .A3 ( ctmn_1231 ) , .A4 ( mem_2_[9] ) , .A5 ( ctmn_1240 ) , 
    .A6 ( mem_11_[9] ) , .Y ( ctmn_1338_CDR1 ) ) ;
OR3X1_HVT ctmi_665 ( .A1 ( ctmn_1335_CDR1 ) , .A2 ( ctmn_1336_CDR1 ) , 
    .A3 ( ctmn_1331_CDR1 ) , .Y ( ctmn_295 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_2 ( .SE ( 1'b0 ) , .EN ( N14 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_2 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_3 ( .SE ( 1'b0 ) , .EN ( N16 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_3 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_5 ( .SE ( 1'b0 ) , .EN ( N18 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_5 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_6 ( .SE ( 1'b0 ) , .EN ( N21 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_6 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_9 ( .SE ( 1'b0 ) , .EN ( N5 ) , .CLK ( clk ) , 
    .GCLK ( clk_clock_gate_mem_reg_9 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_10 ( .SE ( 1'b0 ) , .EN ( N6 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_10 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_11 ( .SE ( 1'b0 ) , .EN ( N7 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_11 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_12 ( .SE ( 1'b0 ) , .EN ( N9 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_12 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_14 ( .SE ( 1'b0 ) , .EN ( N11 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_14 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_15 ( .SE ( 1'b0 ) , .EN ( N12 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_15 ) ) ;
CGLPPRX2_HVT clock_gate_rd_ptr_reg ( .SE ( 1'b0 ) , .EN ( N28 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_rd_ptr_reg ) ) ;
CGLPPRX2_HVT clock_gate_wr_ptr_reg ( .SE ( 1'b0 ) , .EN ( N23 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_wr_ptr_reg ) ) ;
AO221X1_HVT ctmi_1689 ( .A1 ( ctmn_1245 ) , .A2 ( mem_3_[9] ) , 
    .A3 ( ctmn_1244 ) , .A4 ( mem_12_[9] ) , .A5 ( ctmn_1341_CDR1 ) , 
    .Y ( ctmn_1342 ) ) ;
AO221X1_HVT ctmi_1690 ( .A1 ( ctmn_1248 ) , .A2 ( mem_1_[9] ) , 
    .A3 ( ctmn_1246 ) , .A4 ( mem_15_[9] ) , .A5 ( ctmn_1340 ) , 
    .Y ( ctmn_1341_CDR1 ) ) ;
AO221X1_HVT ctmi_1691 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[9] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[9] ) , .A5 ( ctmn_1339 ) , 
    .Y ( ctmn_1340 ) ) ;
AO22X1_HVT ctmi_1692 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[9] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[9] ) , .Y ( ctmn_1339 ) ) ;
AO222X1_HVT ctmi_1693 ( .A1 ( ctmn_1259 ) , .A2 ( mem_9_[9] ) , 
    .A3 ( ctmn_1260 ) , .A4 ( mem_0_[9] ) , .A5 ( ctmn_1258 ) , 
    .A6 ( mem_7_[9] ) , .Y ( ctmn_1343_CDR1 ) ) ;
AO221X1_HVT ctmi_662 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[9] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[9] ) , .A5 ( ctmn_294 ) , 
    .Y ( dout[9] ) ) ;
AO222X1_HVT ctmi_1695 ( .A1 ( ctmn_1231 ) , .A2 ( mem_2_[10] ) , 
    .A3 ( ctmn_1236 ) , .A4 ( mem_5_[10] ) , .A5 ( ctmn_1240 ) , 
    .A6 ( mem_11_[10] ) , .Y ( ctmn_1345_CDR1 ) ) ;
OR3X1_HVT ctmi_663 ( .A1 ( ctmn_1342 ) , .A2 ( ctmn_1343_CDR1 ) , 
    .A3 ( ctmn_1338_CDR1 ) , .Y ( ctmn_294 ) ) ;
AO221X1_HVT ctmi_1697 ( .A1 ( ctmn_1245 ) , .A2 ( mem_3_[10] ) , 
    .A3 ( ctmn_1244 ) , .A4 ( mem_12_[10] ) , .A5 ( ctmn_1348_CDR1 ) , 
    .Y ( ctmn_1349_CDR1 ) ) ;
AO221X1_HVT ctmi_1698 ( .A1 ( ctmn_1246 ) , .A2 ( mem_15_[10] ) , 
    .A3 ( ctmn_1248 ) , .A4 ( mem_1_[10] ) , .A5 ( ctmn_1347_CDR1 ) , 
    .Y ( ctmn_1348_CDR1 ) ) ;
AO221X1_HVT ctmi_1699 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[10] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[10] ) , .A5 ( ctmn_1346_CDR1 ) , 
    .Y ( ctmn_1347_CDR1 ) ) ;
AO22X1_HVT ctmi_1700 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[10] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[10] ) , .Y ( ctmn_1346_CDR1 ) ) ;
AO222X1_HVT ctmi_1701 ( .A1 ( ctmn_1258 ) , .A2 ( mem_7_[10] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[10] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[10] ) , .Y ( ctmn_1350 ) ) ;
AO221X1_HVT ctmi_660 ( .A1 ( ctmn_1242 ) , .A2 ( mem_14_[10] ) , 
    .A3 ( ctmn_1257 ) , .A4 ( mem_4_[10] ) , .A5 ( ctmn_293_CDR1 ) , 
    .Y ( dout[10] ) ) ;
AO222X1_HVT ctmi_1703 ( .A1 ( ctmn_1231 ) , .A2 ( mem_2_[11] ) , 
    .A3 ( ctmn_1236 ) , .A4 ( mem_5_[11] ) , .A5 ( ctmn_1240 ) , 
    .A6 ( mem_11_[11] ) , .Y ( ctmn_1352 ) ) ;
OR3X1_HVT ctmi_661 ( .A1 ( ctmn_1349_CDR1 ) , .A2 ( ctmn_1350 ) , 
    .A3 ( ctmn_1345_CDR1 ) , .Y ( ctmn_293_CDR1 ) ) ;
AO221X1_HVT ctmi_1705 ( .A1 ( ctmn_1245 ) , .A2 ( mem_3_[11] ) , 
    .A3 ( ctmn_1244 ) , .A4 ( mem_12_[11] ) , .A5 ( ctmn_1355 ) , 
    .Y ( ctmn_1356 ) ) ;
AO221X1_HVT ctmi_1706 ( .A1 ( ctmn_1246 ) , .A2 ( mem_15_[11] ) , 
    .A3 ( ctmn_1248 ) , .A4 ( mem_1_[11] ) , .A5 ( ctmn_1354 ) , 
    .Y ( ctmn_1355 ) ) ;
AO221X1_HVT ctmi_1707 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[11] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[11] ) , .A5 ( ctmn_1353 ) , 
    .Y ( ctmn_1354 ) ) ;
AO22X1_HVT ctmi_1708 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[11] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[11] ) , .Y ( ctmn_1353 ) ) ;
AO222X1_HVT ctmi_1709 ( .A1 ( ctmn_1258 ) , .A2 ( mem_7_[11] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[11] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[11] ) , .Y ( ctmn_1357 ) ) ;
AO221X1_HVT ctmi_658 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[11] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[11] ) , .A5 ( ctmn_292 ) , 
    .Y ( dout[11] ) ) ;
AO222X1_HVT ctmi_1711 ( .A1 ( ctmn_1231 ) , .A2 ( mem_2_[12] ) , 
    .A3 ( ctmn_1236 ) , .A4 ( mem_5_[12] ) , .A5 ( ctmn_1240 ) , 
    .A6 ( mem_11_[12] ) , .Y ( ctmn_1359 ) ) ;
OR3X1_HVT ctmi_659 ( .A1 ( ctmn_1356 ) , .A2 ( ctmn_1357 ) , 
    .A3 ( ctmn_1352 ) , .Y ( ctmn_292 ) ) ;
AO221X1_HVT ctmi_1713 ( .A1 ( ctmn_1244 ) , .A2 ( mem_12_[12] ) , 
    .A3 ( ctmn_1245 ) , .A4 ( mem_3_[12] ) , .A5 ( ctmn_1362 ) , 
    .Y ( ctmn_1363 ) ) ;
AO221X1_HVT ctmi_1714 ( .A1 ( ctmn_1246 ) , .A2 ( mem_15_[12] ) , 
    .A3 ( ctmn_1248 ) , .A4 ( mem_1_[12] ) , .A5 ( ctmn_1361 ) , 
    .Y ( ctmn_1362 ) ) ;
AO221X1_HVT ctmi_1715 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[12] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[12] ) , .A5 ( ctmn_1360 ) , 
    .Y ( ctmn_1361 ) ) ;
AO22X1_HVT ctmi_1716 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[12] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[12] ) , .Y ( ctmn_1360 ) ) ;
AO222X1_HVT ctmi_1717 ( .A1 ( ctmn_1258 ) , .A2 ( mem_7_[12] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[12] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[12] ) , .Y ( ctmn_1364 ) ) ;
AO221X1_HVT ctmi_656 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[12] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[12] ) , .A5 ( ctmn_291 ) , 
    .Y ( dout[12] ) ) ;
AO222X1_HVT ctmi_1719 ( .A1 ( ctmn_1240 ) , .A2 ( mem_11_[13] ) , 
    .A3 ( ctmn_1236 ) , .A4 ( mem_5_[13] ) , .A5 ( ctmn_1231 ) , 
    .A6 ( mem_2_[13] ) , .Y ( ctmn_1366 ) ) ;
OR3X1_HVT ctmi_657 ( .A1 ( ctmn_1363 ) , .A2 ( ctmn_1364 ) , 
    .A3 ( ctmn_1359 ) , .Y ( ctmn_291 ) ) ;
AO221X1_HVT ctmi_1721 ( .A1 ( ctmn_1244 ) , .A2 ( mem_12_[13] ) , 
    .A3 ( ctmn_1245 ) , .A4 ( mem_3_[13] ) , .A5 ( ctmn_1369 ) , 
    .Y ( ctmn_1370 ) ) ;
AO221X1_HVT ctmi_1722 ( .A1 ( ctmn_1248 ) , .A2 ( mem_1_[13] ) , 
    .A3 ( ctmn_1246 ) , .A4 ( mem_15_[13] ) , .A5 ( ctmn_1368 ) , 
    .Y ( ctmn_1369 ) ) ;
AO221X1_HVT ctmi_1723 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[13] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[13] ) , .A5 ( ctmn_1367 ) , 
    .Y ( ctmn_1368 ) ) ;
AO22X1_HVT ctmi_1724 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[13] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[13] ) , .Y ( ctmn_1367 ) ) ;
AO222X1_HVT ctmi_1725 ( .A1 ( ctmn_1258 ) , .A2 ( mem_7_[13] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[13] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[13] ) , .Y ( ctmn_1371 ) ) ;
AO221X1_HVT ctmi_654 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[13] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[13] ) , .A5 ( ctmn_290 ) , 
    .Y ( dout[13] ) ) ;
AO222X1_HVT ctmi_1727 ( .A1 ( ctmn_1231 ) , .A2 ( mem_2_[14] ) , 
    .A3 ( ctmn_1236 ) , .A4 ( mem_5_[14] ) , .A5 ( ctmn_1240 ) , 
    .A6 ( mem_11_[14] ) , .Y ( ctmn_1373 ) ) ;
OR3X1_HVT ctmi_655 ( .A1 ( ctmn_1370 ) , .A2 ( ctmn_1371 ) , 
    .A3 ( ctmn_1366 ) , .Y ( ctmn_290 ) ) ;
AO221X1_HVT ctmi_1729 ( .A1 ( ctmn_1244 ) , .A2 ( mem_12_[14] ) , 
    .A3 ( ctmn_1245 ) , .A4 ( mem_3_[14] ) , .A5 ( ctmn_1376 ) , 
    .Y ( ctmn_1377 ) ) ;
AO221X1_HVT ctmi_1730 ( .A1 ( ctmn_1248 ) , .A2 ( mem_1_[14] ) , 
    .A3 ( ctmn_1246 ) , .A4 ( mem_15_[14] ) , .A5 ( ctmn_1375 ) , 
    .Y ( ctmn_1376 ) ) ;
AO221X1_HVT ctmi_1731 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[14] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[14] ) , .A5 ( ctmn_1374 ) , 
    .Y ( ctmn_1375 ) ) ;
AO22X1_HVT ctmi_1732 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[14] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[14] ) , .Y ( ctmn_1374 ) ) ;
AO222X1_HVT ctmi_1733 ( .A1 ( ctmn_1258 ) , .A2 ( mem_7_[14] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[14] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[14] ) , .Y ( ctmn_1378 ) ) ;
AO221X1_HVT ctmi_652 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[14] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[14] ) , .A5 ( ctmn_289 ) , 
    .Y ( dout[14] ) ) ;
AO222X1_HVT ctmi_1735 ( .A1 ( ctmn_1231 ) , .A2 ( mem_2_[15] ) , 
    .A3 ( ctmn_1236 ) , .A4 ( mem_5_[15] ) , .A5 ( ctmn_1240 ) , 
    .A6 ( mem_11_[15] ) , .Y ( ctmn_1380 ) ) ;
OR3X1_HVT ctmi_653 ( .A1 ( ctmn_1377 ) , .A2 ( ctmn_1378 ) , 
    .A3 ( ctmn_1373 ) , .Y ( ctmn_289 ) ) ;
AO221X1_HVT ctmi_1737 ( .A1 ( ctmn_1244 ) , .A2 ( mem_12_[15] ) , 
    .A3 ( ctmn_1245 ) , .A4 ( mem_3_[15] ) , .A5 ( ctmn_1383 ) , 
    .Y ( ctmn_1384 ) ) ;
AO221X1_HVT ctmi_1738 ( .A1 ( ctmn_1246 ) , .A2 ( mem_15_[15] ) , 
    .A3 ( ctmn_1248 ) , .A4 ( mem_1_[15] ) , .A5 ( ctmn_1382 ) , 
    .Y ( ctmn_1383 ) ) ;
AO221X1_HVT ctmi_1739 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[15] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[15] ) , .A5 ( ctmn_1381 ) , 
    .Y ( ctmn_1382 ) ) ;
AO22X1_HVT ctmi_1740 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[15] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[15] ) , .Y ( ctmn_1381 ) ) ;
AO222X1_HVT ctmi_1741 ( .A1 ( ctmn_1258 ) , .A2 ( mem_7_[15] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[15] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[15] ) , .Y ( ctmn_1385 ) ) ;
SDFFX1_HVT mem_reg_0__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[15] ) ) ;
AO222X1_HVT ctmi_1629 ( .A1 ( ctmn_1258 ) , .A2 ( mem_7_[1] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[1] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[1] ) , .Y ( ctmn_1287 ) ) ;
AO222X1_HVT ctmi_1547 ( .A1 ( mem_2_[0] ) , .A2 ( ctmn_1231 ) , 
    .A3 ( mem_11_[0] ) , .A4 ( ctmn_1240 ) , .A5 ( mem_5_[0] ) , 
    .A6 ( ctmn_1236 ) , .Y ( ctmn_1241_CDR1 ) ) ;
INVX0_HVT ctmi_804 ( .A ( N32 ) , .Y ( clkgt_enable_net_1 ) ) ;
AND2X4_HVT ctmi_1548 ( .A1 ( ctmn_1228 ) , .A2 ( phfnn_485 ) , 
    .Y ( ctmn_1231 ) ) ;
AND2X1_HVT ctmi_1549 ( .A1 ( ctmn_1226 ) , .A2 ( ctmn_1227 ) , 
    .Y ( ctmn_1228 ) ) ;
OR3X1_HVT ctmi_651 ( .A1 ( ctmn_1384 ) , .A2 ( ctmn_1385 ) , 
    .A3 ( ctmn_1380 ) , .Y ( ctmn_288 ) ) ;
INVX4_HVT HFSINV_269_1052 ( .A ( ctmn_1222 ) , .Y ( empty ) ) ;
NAND2X0_HVT ctmi_1552 ( .A1 ( rd_ptr[1] ) , .A2 ( N32 ) , .Y ( ctmn_1229 ) ) ;
SDFFX1_HVT mem_reg_0__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[14] ) ) ;
NOR4X1_HVT ctmi_1534 ( .A1 ( count[1] ) , .A2 ( count[0] ) , 
    .A3 ( count[3] ) , .A4 ( count[2] ) , .Y ( ctmn_1220 ) ) ;
INVX0_HVT ctmi_31 ( .A ( ctmn_1223 ) , .Y ( full ) ) ;
INVX0_HVT phfnr_buf_997 ( .A ( ctmn_1389 ) , .Y ( phfnn_490 ) ) ;
AND3X4_HVT ctmi_1570 ( .A1 ( rd_ptr[3] ) , .A2 ( rd_ptr[2] ) , 
    .A3 ( phfnn_486 ) , .Y ( ctmn_1246 ) ) ;
AND2X1_HVT ctmi_1533 ( .A1 ( ctmn_1220 ) , .A2 ( ctmn_1221 ) , 
    .Y ( ctmn_1222 ) ) ;
AND2X4_HVT ctmi_1554 ( .A1 ( ctmn_1232 ) , .A2 ( phfnn_488 ) , 
    .Y ( ctmn_1236 ) ) ;
AND2X1_HVT ctmi_1555 ( .A1 ( ctmn_1226 ) , .A2 ( rd_ptr[2] ) , 
    .Y ( ctmn_1232 ) ) ;
NAND2X0_HVT ctmi_1556 ( .A1 ( rd_ptr[0] ) , .A2 ( ctmn_1233 ) , 
    .Y ( ctmn_1234 ) ) ;
CGLPPRX2_HVT clock_gate_wr_ptr_reg_18 ( .SE ( 1'b0 ) , 
    .EN ( clkgt_enable_net_3 ) , .CLK ( clk_clock_gate_wr_ptr_reg ) , 
    .GCLK ( clk_clock_gate_wr_ptr_reg_clock_gate_wr_ptr_reg_18 ) ) ;
INVX0_HVT ctmi_805 ( .A ( N27 ) , .Y ( clkgt_enable_net_3 ) ) ;
AND2X4_HVT ctmi_1559 ( .A1 ( phfnn_486 ) , .A2 ( ctmn_1239 ) , 
    .Y ( ctmn_1240 ) ) ;
NAND2X0_HVT ctmi_1560 ( .A1 ( rd_ptr[0] ) , .A2 ( rd_ptr[1] ) , 
    .Y ( ctmn_1237 ) ) ;
AND2X1_HVT ctmi_1562 ( .A1 ( ctmn_1227 ) , .A2 ( rd_ptr[3] ) , 
    .Y ( ctmn_1239 ) ) ;
AND3X4_HVT ctmi_1563 ( .A1 ( rd_ptr[3] ) , .A2 ( rd_ptr[2] ) , 
    .A3 ( phfnn_485 ) , .Y ( ctmn_1242 ) ) ;
AO221X1_HVT ctmi_1565 ( .A1 ( mem_6_[0] ) , .A2 ( ctmn_1249 ) , 
    .A3 ( mem_12_[0] ) , .A4 ( ctmn_1244 ) , .A5 ( ctmn_1255_CDR1 ) , 
    .Y ( ctmn_1256_CDR1 ) ) ;
AND3X4_HVT ctmi_1566 ( .A1 ( rd_ptr[3] ) , .A2 ( rd_ptr[2] ) , 
    .A3 ( ctmn_1243 ) , .Y ( ctmn_1244 ) ) ;
AND2X1_HVT ctmi_1567 ( .A1 ( N32 ) , .A2 ( ctmn_1233 ) , .Y ( ctmn_1243 ) ) ;
AND2X4_HVT ctmi_1568 ( .A1 ( phfnn_486 ) , .A2 ( ctmn_1228 ) , 
    .Y ( ctmn_1245 ) ) ;
AO221X1_HVT ctmi_1569 ( .A1 ( mem_3_[0] ) , .A2 ( ctmn_1245 ) , 
    .A3 ( mem_1_[0] ) , .A4 ( ctmn_1248 ) , .A5 ( ctmn_1254_CDR1 ) , 
    .Y ( ctmn_1255_CDR1 ) ) ;
AND2X4_HVT ctmi_1572 ( .A1 ( phfnn_488 ) , .A2 ( ctmn_1228 ) , 
    .Y ( ctmn_1248 ) ) ;
AO221X1_HVT ctmi_1573 ( .A1 ( mem_8_[0] ) , .A2 ( ctmn_1250 ) , 
    .A3 ( mem_15_[0] ) , .A4 ( ctmn_1246 ) , .A5 ( ctmn_1253 ) , 
    .Y ( ctmn_1254_CDR1 ) ) ;
AND2X4_HVT ctmi_1574 ( .A1 ( ctmn_1232 ) , .A2 ( phfnn_485 ) , 
    .Y ( ctmn_1249 ) ) ;
AND2X4_HVT ctmi_1575 ( .A1 ( ctmn_1243 ) , .A2 ( ctmn_1239 ) , 
    .Y ( ctmn_1250 ) ) ;
AO22X1_HVT ctmi_1576 ( .A1 ( mem_10_[0] ) , .A2 ( ctmn_1251 ) , 
    .A3 ( mem_13_[0] ) , .A4 ( ctmn_1252 ) , .Y ( ctmn_1253 ) ) ;
AND2X4_HVT ctmi_1577 ( .A1 ( ctmn_1239 ) , .A2 ( phfnn_485 ) , 
    .Y ( ctmn_1251 ) ) ;
AND3X4_HVT ctmi_1578 ( .A1 ( rd_ptr[3] ) , .A2 ( rd_ptr[2] ) , 
    .A3 ( phfnn_488 ) , .Y ( ctmn_1252 ) ) ;
AND2X4_HVT ctmi_1579 ( .A1 ( ctmn_1232 ) , .A2 ( ctmn_1243 ) , 
    .Y ( ctmn_1257 ) ) ;
AO222X1_HVT ctmi_1580 ( .A1 ( mem_7_[0] ) , .A2 ( ctmn_1258 ) , 
    .A3 ( mem_0_[0] ) , .A4 ( ctmn_1260 ) , .A5 ( mem_9_[0] ) , 
    .A6 ( ctmn_1259 ) , .Y ( ctmn_1261_CDR1 ) ) ;
AND2X4_HVT ctmi_1581 ( .A1 ( ctmn_1232 ) , .A2 ( phfnn_486 ) , 
    .Y ( ctmn_1258 ) ) ;
AND2X4_HVT ctmi_1582 ( .A1 ( phfnn_488 ) , .A2 ( ctmn_1239 ) , 
    .Y ( ctmn_1259 ) ) ;
AND2X4_HVT ctmi_1583 ( .A1 ( ctmn_1243 ) , .A2 ( ctmn_1228 ) , 
    .Y ( ctmn_1260 ) ) ;
endmodule


module fifo_sync_WIDTH16_DEPTH16_1 ( clk , rst_n , wr_en , din , rd_en , 
    dout , full , empty ) ;
input  clk ;
input  rst_n ;
input  wr_en ;
input  [15:0] din ;
input  rd_en ;
output [15:0] dout ;
output full ;
output empty ;

wire [15:0] mem_0_ ;
wire [15:0] mem_1_ ;
wire [15:0] mem_2_ ;
wire [15:0] mem_3_ ;
wire [15:0] mem_4_ ;
wire [15:0] mem_5_ ;
wire [15:0] mem_6_ ;
wire [15:0] mem_7_ ;
wire [15:0] mem_8_ ;
wire [15:0] mem_9_ ;
wire [15:0] mem_10_ ;
wire [15:0] mem_11_ ;
wire [15:0] mem_12_ ;
wire [15:0] mem_13_ ;
wire [15:0] mem_14_ ;
wire [15:0] mem_15_ ;
wire [3:0] wr_ptr ;
wire [3:0] rd_ptr ;
wire [4:0] count ;

AO22X1_HVT ctmi_1628 ( .A1 ( mem_10_[1] ) , .A2 ( ctmn_1251 ) , 
    .A3 ( mem_13_[1] ) , .A4 ( ctmn_1252 ) , .Y ( ctmn_1283 ) ) ;
SDFFX1_HVT mem_reg_0__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[13] ) ) ;
SDFFX1_HVT mem_reg_0__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[12] ) ) ;
SDFFX1_HVT mem_reg_0__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[11] ) ) ;
SDFFX1_HVT mem_reg_0__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[10] ) ) ;
SDFFX1_HVT mem_reg_0__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[9] ) ) ;
SDFFX1_HVT mem_reg_0__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[8] ) ) ;
SDFFX1_HVT mem_reg_0__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[7] ) ) ;
SDFFX1_HVT mem_reg_0__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[6] ) ) ;
SDFFX1_HVT mem_reg_0__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[5] ) ) ;
SDFFX1_HVT mem_reg_0__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[4] ) ) ;
SDFFX1_HVT mem_reg_0__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[3] ) ) ;
SDFFX1_HVT mem_reg_0__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[2] ) ) ;
SDFFX1_HVT mem_reg_0__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[1] ) ) ;
SDFFX1_HVT mem_reg_0__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[0] ) ) ;
SDFFX1_HVT mem_reg_1__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[15] ) ) ;
SDFFX1_HVT mem_reg_1__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[14] ) ) ;
SDFFX1_HVT mem_reg_1__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[13] ) ) ;
SDFFX1_HVT mem_reg_1__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[12] ) ) ;
SDFFX1_HVT mem_reg_1__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[11] ) ) ;
SDFFX1_HVT mem_reg_1__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[10] ) ) ;
SDFFX1_HVT mem_reg_1__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[9] ) ) ;
SDFFX1_HVT mem_reg_1__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[8] ) ) ;
SDFFX1_HVT mem_reg_1__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[7] ) ) ;
SDFFX1_HVT mem_reg_1__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[6] ) ) ;
SDFFX1_HVT mem_reg_1__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[5] ) ) ;
SDFFX1_HVT mem_reg_1__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[4] ) ) ;
SDFFX1_HVT mem_reg_1__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[3] ) ) ;
SDFFX1_HVT mem_reg_1__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[2] ) ) ;
SDFFX1_HVT mem_reg_1__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[1] ) ) ;
SDFFX1_HVT mem_reg_1__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[0] ) ) ;
SDFFX1_HVT mem_reg_2__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[15] ) ) ;
SDFFX1_HVT mem_reg_2__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[14] ) ) ;
SDFFX1_HVT mem_reg_2__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[13] ) ) ;
SDFFX1_HVT mem_reg_2__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[12] ) ) ;
SDFFX1_HVT mem_reg_2__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[11] ) ) ;
SDFFX1_HVT mem_reg_2__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[10] ) ) ;
SDFFX1_HVT mem_reg_2__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[9] ) ) ;
SDFFX1_HVT mem_reg_2__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[8] ) ) ;
SDFFX1_HVT mem_reg_2__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[7] ) ) ;
SDFFX1_HVT mem_reg_2__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[6] ) ) ;
SDFFX1_HVT mem_reg_2__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[5] ) ) ;
SDFFX1_HVT mem_reg_2__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[4] ) ) ;
SDFFX1_HVT mem_reg_2__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[3] ) ) ;
SDFFX1_HVT mem_reg_2__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[2] ) ) ;
SDFFX1_HVT mem_reg_2__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[1] ) ) ;
SDFFX1_HVT mem_reg_2__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[0] ) ) ;
SDFFX1_HVT mem_reg_3__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[15] ) ) ;
SDFFX1_HVT mem_reg_3__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[14] ) ) ;
SDFFX1_HVT mem_reg_3__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[13] ) ) ;
SDFFX1_HVT mem_reg_3__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[12] ) ) ;
SDFFX1_HVT mem_reg_3__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[11] ) ) ;
SDFFX1_HVT mem_reg_3__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[10] ) ) ;
SDFFX1_HVT mem_reg_3__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[9] ) ) ;
SDFFX1_HVT mem_reg_3__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[8] ) ) ;
SDFFX1_HVT mem_reg_3__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[7] ) ) ;
SDFFX1_HVT mem_reg_3__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[6] ) ) ;
SDFFX1_HVT mem_reg_3__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[5] ) ) ;
SDFFX1_HVT mem_reg_3__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[4] ) ) ;
SDFFX1_HVT mem_reg_3__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[3] ) ) ;
SDFFX1_HVT mem_reg_3__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[2] ) ) ;
SDFFX1_HVT mem_reg_3__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[1] ) ) ;
SDFFX1_HVT mem_reg_3__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[0] ) ) ;
SDFFX1_HVT mem_reg_4__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[15] ) ) ;
SDFFX1_HVT mem_reg_4__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[14] ) ) ;
SDFFX1_HVT mem_reg_4__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[13] ) ) ;
SDFFX1_HVT mem_reg_4__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[12] ) ) ;
SDFFX1_HVT mem_reg_4__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[11] ) ) ;
SDFFX1_HVT mem_reg_4__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[10] ) ) ;
SDFFX1_HVT mem_reg_4__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[9] ) ) ;
SDFFX1_HVT mem_reg_4__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[8] ) ) ;
SDFFX1_HVT mem_reg_4__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[7] ) ) ;
SDFFX1_HVT mem_reg_4__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[6] ) ) ;
SDFFX1_HVT mem_reg_4__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[5] ) ) ;
SDFFX1_HVT mem_reg_4__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[4] ) ) ;
SDFFX1_HVT mem_reg_4__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[3] ) ) ;
SDFFX1_HVT mem_reg_4__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[2] ) ) ;
SDFFX1_HVT mem_reg_4__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[1] ) ) ;
SDFFX1_HVT mem_reg_4__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[0] ) ) ;
SDFFX1_HVT mem_reg_5__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[15] ) ) ;
SDFFX1_HVT mem_reg_5__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[14] ) ) ;
SDFFX1_HVT mem_reg_5__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[13] ) ) ;
SDFFX1_HVT mem_reg_5__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[12] ) ) ;
SDFFX1_HVT mem_reg_5__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[11] ) ) ;
SDFFX1_HVT mem_reg_5__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[10] ) ) ;
SDFFX1_HVT mem_reg_5__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[9] ) ) ;
SDFFX1_HVT mem_reg_5__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[8] ) ) ;
SDFFX1_HVT mem_reg_5__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[7] ) ) ;
SDFFX1_HVT mem_reg_5__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[6] ) ) ;
SDFFX1_HVT mem_reg_5__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[5] ) ) ;
SDFFX1_HVT mem_reg_5__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[4] ) ) ;
SDFFX1_HVT mem_reg_5__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[3] ) ) ;
SDFFX1_HVT mem_reg_5__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[2] ) ) ;
SDFFX1_HVT mem_reg_5__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[1] ) ) ;
SDFFX1_HVT mem_reg_5__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[0] ) ) ;
SDFFX1_HVT mem_reg_6__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[15] ) ) ;
SDFFX1_HVT mem_reg_6__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[14] ) ) ;
SDFFX1_HVT mem_reg_6__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[13] ) ) ;
SDFFX1_HVT mem_reg_6__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[12] ) ) ;
SDFFX1_HVT mem_reg_6__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[11] ) ) ;
SDFFX1_HVT mem_reg_6__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[10] ) ) ;
SDFFX1_HVT mem_reg_6__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[9] ) ) ;
SDFFX1_HVT mem_reg_6__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[8] ) ) ;
SDFFX1_HVT mem_reg_6__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[7] ) ) ;
SDFFX1_HVT mem_reg_6__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[6] ) ) ;
SDFFX1_HVT mem_reg_6__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[5] ) ) ;
SDFFX1_HVT mem_reg_6__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[4] ) ) ;
SDFFX1_HVT mem_reg_6__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[3] ) ) ;
SDFFX1_HVT mem_reg_6__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[2] ) ) ;
SDFFX1_HVT mem_reg_6__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[1] ) ) ;
SDFFX1_HVT mem_reg_6__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[0] ) ) ;
SDFFX1_HVT mem_reg_7__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[15] ) ) ;
SDFFX1_HVT mem_reg_7__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[14] ) ) ;
SDFFX1_HVT mem_reg_7__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[13] ) ) ;
SDFFX1_HVT mem_reg_7__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[12] ) ) ;
SDFFX1_HVT mem_reg_7__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[11] ) ) ;
SDFFX1_HVT mem_reg_7__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[10] ) ) ;
SDFFX1_HVT mem_reg_7__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[9] ) ) ;
SDFFX1_HVT mem_reg_7__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[8] ) ) ;
SDFFX1_HVT mem_reg_7__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[7] ) ) ;
SDFFX1_HVT mem_reg_7__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[6] ) ) ;
SDFFX1_HVT mem_reg_7__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[5] ) ) ;
SDFFX1_HVT mem_reg_7__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[4] ) ) ;
SDFFX1_HVT mem_reg_7__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[3] ) ) ;
SDFFX1_HVT mem_reg_7__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[2] ) ) ;
SDFFX1_HVT mem_reg_7__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[1] ) ) ;
SDFFX1_HVT mem_reg_7__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[0] ) ) ;
SDFFX1_HVT mem_reg_8__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[15] ) ) ;
SDFFX1_HVT mem_reg_8__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[14] ) ) ;
SDFFX1_HVT mem_reg_8__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[13] ) ) ;
SDFFX1_HVT mem_reg_8__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[12] ) ) ;
SDFFX1_HVT mem_reg_8__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[11] ) ) ;
SDFFX1_HVT mem_reg_8__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[10] ) ) ;
SDFFX1_HVT mem_reg_8__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[9] ) ) ;
SDFFX1_HVT mem_reg_8__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[8] ) ) ;
SDFFX1_HVT mem_reg_8__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[7] ) ) ;
SDFFX1_HVT mem_reg_8__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[6] ) ) ;
SDFFX1_HVT mem_reg_8__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[5] ) ) ;
SDFFX1_HVT mem_reg_8__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[4] ) ) ;
SDFFX1_HVT mem_reg_8__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[3] ) ) ;
SDFFX1_HVT mem_reg_8__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[2] ) ) ;
SDFFX1_HVT mem_reg_8__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[1] ) ) ;
SDFFX1_HVT mem_reg_8__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[0] ) ) ;
SDFFX1_HVT mem_reg_9__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[15] ) ) ;
SDFFX1_HVT mem_reg_9__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[14] ) ) ;
SDFFX1_HVT mem_reg_9__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[13] ) ) ;
SDFFX1_HVT mem_reg_9__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[12] ) ) ;
SDFFX1_HVT mem_reg_9__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[11] ) ) ;
SDFFX1_HVT mem_reg_9__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[10] ) ) ;
SDFFX1_HVT mem_reg_9__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[9] ) ) ;
SDFFX1_HVT mem_reg_9__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[8] ) ) ;
SDFFX1_HVT mem_reg_9__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[7] ) ) ;
SDFFX1_HVT mem_reg_9__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[6] ) ) ;
SDFFX1_HVT mem_reg_9__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[5] ) ) ;
SDFFX1_HVT mem_reg_9__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[4] ) ) ;
SDFFX1_HVT mem_reg_9__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[3] ) ) ;
SDFFX1_HVT mem_reg_9__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[2] ) ) ;
SDFFX1_HVT mem_reg_9__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[1] ) ) ;
SDFFX1_HVT mem_reg_9__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[0] ) ) ;
SDFFX1_HVT mem_reg_10__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[15] ) ) ;
SDFFX1_HVT mem_reg_10__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[14] ) ) ;
SDFFX1_HVT mem_reg_10__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[13] ) ) ;
SDFFX1_HVT mem_reg_10__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[12] ) ) ;
SDFFX1_HVT mem_reg_10__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[11] ) ) ;
SDFFX1_HVT mem_reg_10__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[10] ) ) ;
SDFFX1_HVT mem_reg_10__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[9] ) ) ;
SDFFX1_HVT mem_reg_10__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[8] ) ) ;
SDFFX1_HVT mem_reg_10__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[7] ) ) ;
SDFFX1_HVT mem_reg_10__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[6] ) ) ;
SDFFX1_HVT mem_reg_10__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[5] ) ) ;
SDFFX1_HVT mem_reg_10__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[4] ) ) ;
SDFFX1_HVT mem_reg_10__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[3] ) ) ;
SDFFX1_HVT mem_reg_10__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[2] ) ) ;
SDFFX1_HVT mem_reg_10__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[1] ) ) ;
SDFFX1_HVT mem_reg_10__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[0] ) ) ;
SDFFX1_HVT mem_reg_11__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[15] ) ) ;
SDFFX1_HVT mem_reg_11__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[14] ) ) ;
SDFFX1_HVT mem_reg_11__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[13] ) ) ;
SDFFX1_HVT mem_reg_11__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[12] ) ) ;
SDFFX1_HVT mem_reg_11__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[11] ) ) ;
SDFFX1_HVT mem_reg_11__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[10] ) ) ;
SDFFX1_HVT mem_reg_11__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[9] ) ) ;
SDFFX1_HVT mem_reg_11__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[8] ) ) ;
SDFFX1_HVT mem_reg_11__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[7] ) ) ;
SDFFX1_HVT mem_reg_11__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[6] ) ) ;
SDFFX1_HVT mem_reg_11__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[5] ) ) ;
SDFFX1_HVT mem_reg_11__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[4] ) ) ;
SDFFX1_HVT mem_reg_11__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[3] ) ) ;
SDFFX1_HVT mem_reg_11__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[2] ) ) ;
SDFFX1_HVT mem_reg_11__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[1] ) ) ;
SDFFX1_HVT mem_reg_11__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[0] ) ) ;
SDFFX1_HVT mem_reg_12__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[15] ) ) ;
SDFFX1_HVT mem_reg_12__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[14] ) ) ;
SDFFX1_HVT mem_reg_12__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[13] ) ) ;
SDFFX1_HVT mem_reg_12__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[12] ) ) ;
SDFFX1_HVT mem_reg_12__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[11] ) ) ;
SDFFX1_HVT mem_reg_12__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[10] ) ) ;
SDFFX1_HVT mem_reg_12__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[9] ) ) ;
SDFFX1_HVT mem_reg_12__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[8] ) ) ;
SDFFX1_HVT mem_reg_12__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[7] ) ) ;
SDFFX1_HVT mem_reg_12__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[6] ) ) ;
SDFFX1_HVT mem_reg_12__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[5] ) ) ;
SDFFX1_HVT mem_reg_12__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[4] ) ) ;
SDFFX1_HVT mem_reg_12__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[3] ) ) ;
SDFFX1_HVT mem_reg_12__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[2] ) ) ;
SDFFX1_HVT mem_reg_12__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[1] ) ) ;
SDFFX1_HVT mem_reg_12__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[0] ) ) ;
SDFFX1_HVT mem_reg_13__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[15] ) ) ;
SDFFX1_HVT mem_reg_13__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[14] ) ) ;
SDFFX1_HVT mem_reg_13__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[13] ) ) ;
SDFFX1_HVT mem_reg_13__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[12] ) ) ;
SDFFX1_HVT mem_reg_13__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[11] ) ) ;
SDFFX1_HVT mem_reg_13__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[10] ) ) ;
SDFFX1_HVT mem_reg_13__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[9] ) ) ;
SDFFX1_HVT mem_reg_13__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[8] ) ) ;
SDFFX1_HVT mem_reg_13__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[7] ) ) ;
SDFFX1_HVT mem_reg_13__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[6] ) ) ;
SDFFX1_HVT mem_reg_13__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[5] ) ) ;
SDFFX1_HVT mem_reg_13__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[4] ) ) ;
SDFFX1_HVT mem_reg_13__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[3] ) ) ;
SDFFX1_HVT mem_reg_13__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[2] ) ) ;
SDFFX1_HVT mem_reg_13__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[1] ) ) ;
SDFFX1_HVT mem_reg_13__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[0] ) ) ;
SDFFX1_HVT mem_reg_14__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[15] ) ) ;
SDFFX1_HVT mem_reg_14__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[14] ) ) ;
SDFFX1_HVT mem_reg_14__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[13] ) ) ;
SDFFX1_HVT mem_reg_14__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[12] ) ) ;
SDFFX1_HVT mem_reg_14__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[11] ) ) ;
SDFFX1_HVT mem_reg_14__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[10] ) ) ;
SDFFX1_HVT mem_reg_14__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[9] ) ) ;
SDFFX1_HVT mem_reg_14__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[8] ) ) ;
SDFFX1_HVT mem_reg_14__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[7] ) ) ;
SDFFX1_HVT mem_reg_14__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[6] ) ) ;
SDFFX1_HVT mem_reg_14__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[5] ) ) ;
SDFFX1_HVT mem_reg_14__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[4] ) ) ;
SDFFX1_HVT mem_reg_14__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[3] ) ) ;
SDFFX1_HVT mem_reg_14__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[2] ) ) ;
SDFFX1_HVT mem_reg_14__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[1] ) ) ;
SDFFX1_HVT mem_reg_14__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[0] ) ) ;
SDFFX1_HVT mem_reg_15__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[15] ) ) ;
SDFFX1_HVT mem_reg_15__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[14] ) ) ;
SDFFX1_HVT mem_reg_15__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[13] ) ) ;
SDFFX1_HVT mem_reg_15__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[12] ) ) ;
SDFFX1_HVT mem_reg_15__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[11] ) ) ;
SDFFX1_HVT mem_reg_15__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[10] ) ) ;
SDFFX1_HVT mem_reg_15__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[9] ) ) ;
SDFFX1_HVT mem_reg_15__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[8] ) ) ;
SDFFX1_HVT mem_reg_15__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[7] ) ) ;
SDFFX1_HVT mem_reg_15__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[6] ) ) ;
SDFFX1_HVT mem_reg_15__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[5] ) ) ;
SDFFX1_HVT mem_reg_15__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[4] ) ) ;
SDFFX1_HVT mem_reg_15__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[3] ) ) ;
SDFFX1_HVT mem_reg_15__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[2] ) ) ;
SDFFX1_HVT mem_reg_15__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[1] ) ) ;
SDFFX1_HVT mem_reg_15__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[0] ) ) ;
NAND2X0_HVT ctmi_1533 ( .A1 ( ctmn_1220 ) , .A2 ( ctmn_1221 ) , 
    .Y ( ctmn_1222 ) ) ;
NAND2X0_HVT ctmi_1537 ( .A1 ( count[4] ) , .A2 ( ctmn_1220 ) , 
    .Y ( ctmn_1223 ) ) ;
SDFFARX1_HVT wr_ptr_reg_1_ ( .D ( N26 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_wr_ptr_reg_clock_gate_wr_ptr_reg_18 ) , 
    .RSTB ( rst_n ) , .Q ( wr_ptr[1] ) , .QN ( ctmn_1268 ) ) ;
SDFFARX1_HVT wr_ptr_reg_0_ ( .D ( N27 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_wr_ptr_reg ) , .RSTB ( rst_n ) , .Q ( wr_ptr[0] ) , 
    .QN ( N27 ) ) ;
SDFFARX1_HVT rd_ptr_reg_3_ ( .D ( N29 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_rd_ptr_reg_clock_gate_rd_ptr_reg_17 ) , 
    .RSTB ( rst_n ) , .Q ( rd_ptr[3] ) , .QN ( ctmn_1226 ) ) ;
SDFFARX1_HVT rd_ptr_reg_2_ ( .D ( N30 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_rd_ptr_reg_clock_gate_rd_ptr_reg_17 ) , 
    .RSTB ( rst_n ) , .Q ( rd_ptr[2] ) , .QN ( ctmn_1227 ) ) ;
SDFFARX1_HVT rd_ptr_reg_1_ ( .D ( N31 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_rd_ptr_reg_clock_gate_rd_ptr_reg_17 ) , 
    .RSTB ( rst_n ) , .Q ( rd_ptr[1] ) , .QN ( ctmn_1233 ) ) ;
SDFFARX1_HVT rd_ptr_reg_0_ ( .D ( N32 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_rd_ptr_reg ) , .RSTB ( rst_n ) , .Q ( rd_ptr[0] ) , 
    .QN ( N32 ) ) ;
SDFFARX1_HVT count_reg_4_ ( .D ( clkgt_nextstate_net_9 ) , .SI ( 1'b0 ) , 
    .SE ( 1'b0 ) , .CLK ( clk_clock_gate_count_reg ) , .RSTB ( rst_n ) , 
    .Q ( count[4] ) , .QN ( ctmn_1221 ) ) ;
SDFFARX1_HVT count_reg_3_ ( .D ( clkgt_nextstate_net_7 ) , .SI ( 1'b0 ) , 
    .SE ( 1'b0 ) , .CLK ( clk_clock_gate_count_reg_clock_gate_count_reg_16 ) , 
    .RSTB ( rst_n ) , .Q ( count[3] ) ) ;
SDFFARX1_HVT count_reg_2_ ( .D ( clkgt_nextstate_net_5 ) , .SI ( 1'b0 ) , 
    .SE ( 1'b0 ) , .CLK ( clk_clock_gate_count_reg_clock_gate_count_reg_16 ) , 
    .RSTB ( rst_n ) , .Q ( count[2] ) ) ;
SDFFARX1_HVT count_reg_1_ ( .D ( clkgt_nextstate_net_3 ) , .SI ( 1'b0 ) , 
    .SE ( 1'b0 ) , .CLK ( clk_clock_gate_count_reg_clock_gate_count_reg_16 ) , 
    .RSTB ( rst_n ) , .Q ( count[1] ) ) ;
SDFFARX1_HVT count_reg_0_ ( .D ( clkgt_nextstate_net_0 ) , .SI ( 1'b0 ) , 
    .SE ( 1'b0 ) , .CLK ( clk_clock_gate_count_reg_clock_gate_count_reg_16 ) , 
    .RSTB ( rst_n ) , .Q ( count[0] ) , .QN ( clkgt_nextstate_net_0 ) ) ;
SDFFARX1_HVT wr_ptr_reg_3_ ( .D ( N24 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_wr_ptr_reg_clock_gate_wr_ptr_reg_18 ) , 
    .RSTB ( rst_n ) , .Q ( wr_ptr[3] ) , .QN ( ctmn_1275 ) ) ;
SDFFARX1_HVT wr_ptr_reg_2_ ( .D ( N25 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_wr_ptr_reg_clock_gate_wr_ptr_reg_18 ) , 
    .RSTB ( rst_n ) , .Q ( wr_ptr[2] ) , .QN ( ctmn_1273 ) ) ;
AND2X2_HVT ctmi_1539 ( .A1 ( ctmn_1223 ) , .A2 ( wr_en ) , .Y ( N23 ) ) ;
NAND2X0_HVT ctmi_1540 ( .A1 ( rd_en ) , .A2 ( ctmn_1222 ) , .Y ( ctmn_1224 ) ) ;
OR2X1_HVT ctmi_1542 ( .A1 ( N23 ) , .A2 ( N28 ) , .Y ( clkgt_enable_net_0 ) ) ;
CGLPPRX2_HVT clock_gate_rd_ptr_reg_17 ( .SE ( 1'b0 ) , 
    .EN ( clkgt_enable_net_1 ) , .CLK ( clk_clock_gate_rd_ptr_reg ) , 
    .GCLK ( clk_clock_gate_rd_ptr_reg_clock_gate_rd_ptr_reg_17 ) ) ;
NAND2X0_HVT ctmi_1544 ( .A1 ( N23 ) , .A2 ( N28 ) , .Y ( ctmn_1225 ) ) ;
AND3X1_HVT ctmi_348 ( .A1 ( count[1] ) , .A2 ( count[0] ) , 
    .A3 ( ctmn_1224 ) , .Y ( ctmn_1389 ) ) ;
CGLPPRX2_HVT clock_gate_count_reg_16 ( .SE ( 1'b0 ) , .EN ( ctmn_1225 ) , 
    .CLK ( clk_clock_gate_count_reg ) , 
    .GCLK ( clk_clock_gate_count_reg_clock_gate_count_reg_16 ) ) ;
NAND2X0_HVT ctmi_1748 ( .A1 ( ctmn_1265 ) , .A2 ( ctmn_1269 ) , .Y ( N26 ) ) ;
OA21X1_HVT ctmi_1742 ( .A1 ( wr_ptr[2] ) , .A2 ( ctmn_1272 ) , 
    .A3 ( ctmn_1263 ) , .Y ( N25 ) ) ;
AO21X1_HVT ctmi_1743 ( .A1 ( ctmn_1387 ) , .A2 ( phfnn_481 ) , 
    .A3 ( phfnn_482 ) , .Y ( clkgt_nextstate_net_3 ) ) ;
INVX0_HVT phfnr_buf_989 ( .A ( ctmn_1278 ) , .Y ( phfnn_482 ) ) ;
AO22X1_HVT ctmi_1750 ( .A1 ( ctmn_1275 ) , .A2 ( phfnn_475 ) , 
    .A3 ( wr_ptr[3] ) , .A4 ( ctmn_1263 ) , .Y ( N24 ) ) ;
AO22X1_HVT ctmi_1749 ( .A1 ( ctmn_1227 ) , .A2 ( phfnn_477 ) , 
    .A3 ( rd_ptr[2] ) , .A4 ( ctmn_1237 ) , .Y ( N30 ) ) ;
AND4X1_HVT ctmi_1585 ( .A1 ( N23 ) , .A2 ( rst_n ) , .A3 ( wr_ptr[3] ) , 
    .A4 ( phfnn_475 ) , .Y ( N21 ) ) ;
AO21X1_HVT ctmi_1747 ( .A1 ( rd_ptr[3] ) , .A2 ( HFSNET_0 ) , 
    .A3 ( ctmn_1258 ) , .Y ( N29 ) ) ;
OA222X1_HVT ctmi_1744 ( .A1 ( count[1] ) , .A2 ( count[0] ) , 
    .A3 ( count[1] ) , .A4 ( ctmn_1224 ) , .A5 ( count[0] ) , .A6 ( wr_en ) , 
    .Y ( ctmn_1387 ) ) ;
INVX0_HVT phfnr_buf_982 ( .A ( ctmn_1263 ) , .Y ( phfnn_475 ) ) ;
NAND3X0_HVT ctmi_1586 ( .A1 ( wr_ptr[0] ) , .A2 ( wr_ptr[1] ) , 
    .A3 ( wr_ptr[2] ) , .Y ( ctmn_1263 ) ) ;
NAND2X0_HVT ctmi_1746 ( .A1 ( ctmn_1234 ) , .A2 ( ctmn_1229 ) , .Y ( N31 ) ) ;
OAI22X1_HVT ctmi_1751 ( .A1 ( count[4] ) , .A2 ( ctmn_1390 ) , 
    .A3 ( ctmn_1391 ) , .A4 ( ctmn_1220 ) , .Y ( clkgt_nextstate_net_9 ) ) ;
INVX0_HVT phfnr_buf_981 ( .A ( ctmn_1265 ) , .Y ( phfnn_474 ) ) ;
NAND3X0_HVT ctmi_1752 ( .A1 ( count[3] ) , .A2 ( count[2] ) , 
    .A3 ( ctmn_1389 ) , .Y ( ctmn_1390 ) ) ;
INVX0_HVT phfnr_buf_983 ( .A ( ctmn_1229 ) , .Y ( phfnn_476 ) ) ;
NAND2X0_HVT ctmi_1754 ( .A1 ( count[4] ) , .A2 ( ctmn_1390 ) , 
    .Y ( ctmn_1391 ) ) ;
AND2X1_HVT ctmi_1588 ( .A1 ( phfnn_474 ) , .A2 ( ctmn_1267 ) , .Y ( N18 ) ) ;
NAND2X0_HVT ctmi_1589 ( .A1 ( wr_ptr[1] ) , .A2 ( N27 ) , .Y ( ctmn_1265 ) ) ;
INVX0_HVT phfnr_buf_984 ( .A ( ctmn_1237 ) , .Y ( phfnn_477 ) ) ;
AND4X1_HVT ctmi_1591 ( .A1 ( N23 ) , .A2 ( wr_ptr[2] ) , .A3 ( rst_n ) , 
    .A4 ( wr_ptr[3] ) , .Y ( ctmn_1267 ) ) ;
AND2X1_HVT ctmi_1592 ( .A1 ( ctmn_1267 ) , .A2 ( phfnn_478 ) , .Y ( N17 ) ) ;
NAND2X0_HVT ctmi_1593 ( .A1 ( wr_ptr[0] ) , .A2 ( ctmn_1268 ) , 
    .Y ( ctmn_1269 ) ) ;
INVX0_HVT phfnr_buf_985 ( .A ( ctmn_1269 ) , .Y ( phfnn_478 ) ) ;
INVX0_HVT phfnr_buf_986 ( .A ( ctmn_1234 ) , .Y ( phfnn_479 ) ) ;
AND2X1_HVT ctmi_1596 ( .A1 ( ctmn_1267 ) , .A2 ( ctmn_1271 ) , .Y ( N16 ) ) ;
AND2X1_HVT ctmi_1597 ( .A1 ( N27 ) , .A2 ( ctmn_1268 ) , .Y ( ctmn_1271 ) ) ;
AND2X1_HVT ctmi_1598 ( .A1 ( ctmn_1272 ) , .A2 ( ctmn_1274 ) , .Y ( N14 ) ) ;
AND2X1_HVT ctmi_1599 ( .A1 ( wr_ptr[0] ) , .A2 ( wr_ptr[1] ) , 
    .Y ( ctmn_1272 ) ) ;
AND4X1_HVT ctmi_1600 ( .A1 ( ctmn_1273 ) , .A2 ( N23 ) , .A3 ( rst_n ) , 
    .A4 ( wr_ptr[3] ) , .Y ( ctmn_1274 ) ) ;
XOR2X1_HVT ctmi_1616 ( .A1 ( ctmn_1280 ) , .A2 ( count[2] ) , 
    .Y ( clkgt_nextstate_net_5 ) ) ;
AND2X1_HVT ctmi_1605 ( .A1 ( ctmn_1272 ) , .A2 ( ctmn_1276 ) , .Y ( N10 ) ) ;
INVX0_HVT HFSINV_413_1043 ( .A ( ctmn_1246 ) , .Y ( HFSNET_0 ) ) ;
AND2X1_HVT ctmi_1602 ( .A1 ( phfnn_474 ) , .A2 ( ctmn_1274 ) , .Y ( N13 ) ) ;
AND2X1_HVT ctmi_1603 ( .A1 ( phfnn_478 ) , .A2 ( ctmn_1274 ) , .Y ( N12 ) ) ;
AND2X1_HVT ctmi_1604 ( .A1 ( ctmn_1271 ) , .A2 ( ctmn_1274 ) , .Y ( N11 ) ) ;
NAND2X0_HVT ctmi_1617 ( .A1 ( ctmn_1278 ) , .A2 ( phfnn_481 ) , 
    .Y ( ctmn_1280 ) ) ;
AND4X1_HVT ctmi_1606 ( .A1 ( ctmn_1275 ) , .A2 ( N23 ) , .A3 ( wr_ptr[2] ) , 
    .A4 ( rst_n ) , .Y ( ctmn_1276 ) ) ;
INVX0_HVT ctmi_28 ( .A ( ctmn_1224 ) , .Y ( N28 ) ) ;
AND2X1_HVT ctmi_1608 ( .A1 ( phfnn_474 ) , .A2 ( ctmn_1276 ) , .Y ( N9 ) ) ;
AND2X1_HVT ctmi_1609 ( .A1 ( phfnn_478 ) , .A2 ( ctmn_1276 ) , .Y ( N7 ) ) ;
AND2X1_HVT ctmi_1610 ( .A1 ( ctmn_1271 ) , .A2 ( ctmn_1276 ) , .Y ( N6 ) ) ;
AND2X1_HVT ctmi_1611 ( .A1 ( ctmn_1272 ) , .A2 ( ctmn_1277 ) , .Y ( N5 ) ) ;
AND4X1_HVT ctmi_1612 ( .A1 ( ctmn_1275 ) , .A2 ( ctmn_1273 ) , .A3 ( N23 ) , 
    .A4 ( rst_n ) , .Y ( ctmn_1277 ) ) ;
AND2X1_HVT ctmi_1613 ( .A1 ( phfnn_474 ) , .A2 ( ctmn_1277 ) , .Y ( N4 ) ) ;
AND2X1_HVT ctmi_1614 ( .A1 ( phfnn_478 ) , .A2 ( ctmn_1277 ) , .Y ( N3 ) ) ;
AND2X1_HVT ctmi_1615 ( .A1 ( ctmn_1271 ) , .A2 ( ctmn_1277 ) , .Y ( N2 ) ) ;
OR3X1_HVT ctmi_1618 ( .A1 ( count[1] ) , .A2 ( count[0] ) , .A3 ( N23 ) , 
    .Y ( ctmn_1278 ) ) ;
AO221X2_HVT ctmi_618 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[15] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[15] ) , .A5 ( ctmn_272 ) , 
    .Y ( dout[15] ) ) ;
XNOR2X1_HVT ctmi_1620 ( .A1 ( count[3] ) , .A2 ( ctmn_1281 ) , 
    .Y ( clkgt_nextstate_net_7 ) ) ;
MUX21X1_HVT ctmi_1621 ( .A1 ( ctmn_1278 ) , .A2 ( phfnn_481 ) , 
    .S0 ( count[2] ) , .Y ( ctmn_1281 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg ( .SE ( 1'b0 ) , .EN ( N2 ) , .CLK ( clk ) , 
    .GCLK ( clk_clock_gate_mem_reg ) ) ;
AO221X2_HVT ctmi_648 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[0] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[0] ) , .A5 ( ctmn_287 ) , 
    .Y ( dout[0] ) ) ;
AO222X1_HVT ctmi_1623 ( .A1 ( ctmn_1231 ) , .A2 ( mem_2_[1] ) , 
    .A3 ( ctmn_1240 ) , .A4 ( mem_11_[1] ) , .A5 ( ctmn_1236 ) , 
    .A6 ( mem_5_[1] ) , .Y ( ctmn_1282_CDR1 ) ) ;
OR3X1_HVT ctmi_649 ( .A1 ( ctmn_1256 ) , .A2 ( ctmn_1261 ) , 
    .A3 ( ctmn_1241 ) , .Y ( ctmn_287 ) ) ;
AO221X1_HVT ctmi_1625 ( .A1 ( ctmn_1244 ) , .A2 ( mem_12_[1] ) , 
    .A3 ( ctmn_1245 ) , .A4 ( mem_3_[1] ) , .A5 ( ctmn_1285_CDR1 ) , 
    .Y ( ctmn_1286_CDR1 ) ) ;
AO221X1_HVT ctmi_1626 ( .A1 ( ctmn_1248 ) , .A2 ( mem_1_[1] ) , 
    .A3 ( ctmn_1246 ) , .A4 ( mem_15_[1] ) , .A5 ( ctmn_1284_CDR1 ) , 
    .Y ( ctmn_1285_CDR1 ) ) ;
AO221X1_HVT ctmi_1627 ( .A1 ( mem_6_[1] ) , .A2 ( ctmn_1249 ) , 
    .A3 ( mem_8_[1] ) , .A4 ( ctmn_1250 ) , .A5 ( ctmn_1283 ) , 
    .Y ( ctmn_1284_CDR1 ) ) ;
AO221X2_HVT ctmi_646 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[1] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[1] ) , .A5 ( ctmn_286 ) , 
    .Y ( dout[1] ) ) ;
AO222X1_HVT ctmi_1631 ( .A1 ( ctmn_1231 ) , .A2 ( mem_2_[2] ) , 
    .A3 ( ctmn_1236 ) , .A4 ( mem_5_[2] ) , .A5 ( ctmn_1240 ) , 
    .A6 ( mem_11_[2] ) , .Y ( ctmn_1289_CDR1 ) ) ;
OR3X1_HVT ctmi_647 ( .A1 ( ctmn_1286_CDR1 ) , .A2 ( ctmn_1287 ) , 
    .A3 ( ctmn_1282_CDR1 ) , .Y ( ctmn_286 ) ) ;
AO221X1_HVT ctmi_1633 ( .A1 ( ctmn_1245 ) , .A2 ( mem_3_[2] ) , 
    .A3 ( ctmn_1244 ) , .A4 ( mem_12_[2] ) , .A5 ( ctmn_1292_CDR1 ) , 
    .Y ( ctmn_1293_CDR1 ) ) ;
AO221X1_HVT ctmi_1634 ( .A1 ( ctmn_1246 ) , .A2 ( mem_15_[2] ) , 
    .A3 ( ctmn_1248 ) , .A4 ( mem_1_[2] ) , .A5 ( ctmn_1291 ) , 
    .Y ( ctmn_1292_CDR1 ) ) ;
AO221X1_HVT ctmi_1635 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[2] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[2] ) , .A5 ( ctmn_1290 ) , 
    .Y ( ctmn_1291 ) ) ;
AO22X1_HVT ctmi_1636 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[2] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[2] ) , .Y ( ctmn_1290 ) ) ;
AO222X1_HVT ctmi_1637 ( .A1 ( ctmn_1258 ) , .A2 ( mem_7_[2] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[2] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[2] ) , .Y ( ctmn_1294 ) ) ;
AO221X2_HVT ctmi_644 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[2] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[2] ) , .A5 ( ctmn_285 ) , 
    .Y ( dout[2] ) ) ;
AO222X1_HVT ctmi_1639 ( .A1 ( ctmn_1236 ) , .A2 ( mem_5_[3] ) , 
    .A3 ( ctmn_1231 ) , .A4 ( mem_2_[3] ) , .A5 ( ctmn_1240 ) , 
    .A6 ( mem_11_[3] ) , .Y ( ctmn_1296_CDR1 ) ) ;
OR3X1_HVT ctmi_645 ( .A1 ( ctmn_1293_CDR1 ) , .A2 ( ctmn_1294 ) , 
    .A3 ( ctmn_1289_CDR1 ) , .Y ( ctmn_285 ) ) ;
AO221X1_HVT ctmi_1641 ( .A1 ( ctmn_1244 ) , .A2 ( mem_12_[3] ) , 
    .A3 ( ctmn_1245 ) , .A4 ( mem_3_[3] ) , .A5 ( ctmn_1299_CDR1 ) , 
    .Y ( ctmn_1300_CDR1 ) ) ;
AO221X1_HVT ctmi_1642 ( .A1 ( ctmn_1246 ) , .A2 ( mem_15_[3] ) , 
    .A3 ( ctmn_1248 ) , .A4 ( mem_1_[3] ) , .A5 ( ctmn_1298_CDR1 ) , 
    .Y ( ctmn_1299_CDR1 ) ) ;
AO221X1_HVT ctmi_1643 ( .A1 ( ctmn_1252 ) , .A2 ( mem_13_[3] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[3] ) , .A5 ( ctmn_1297_CDR1 ) , 
    .Y ( ctmn_1298_CDR1 ) ) ;
AO22X1_HVT ctmi_1644 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[3] ) , 
    .A3 ( ctmn_1249 ) , .A4 ( mem_6_[3] ) , .Y ( ctmn_1297_CDR1 ) ) ;
AO222X1_HVT ctmi_1645 ( .A1 ( ctmn_1258 ) , .A2 ( mem_7_[3] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[3] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[3] ) , .Y ( ctmn_1301_CDR1 ) ) ;
AO221X2_HVT ctmi_642 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[3] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[3] ) , .A5 ( ctmn_284 ) , 
    .Y ( dout[3] ) ) ;
AO222X1_HVT ctmi_1647 ( .A1 ( ctmn_1231 ) , .A2 ( mem_2_[4] ) , 
    .A3 ( ctmn_1236 ) , .A4 ( mem_5_[4] ) , .A5 ( ctmn_1240 ) , 
    .A6 ( mem_11_[4] ) , .Y ( ctmn_1303 ) ) ;
OR3X1_HVT ctmi_643 ( .A1 ( ctmn_1300_CDR1 ) , .A2 ( ctmn_1301_CDR1 ) , 
    .A3 ( ctmn_1296_CDR1 ) , .Y ( ctmn_284 ) ) ;
AO221X1_HVT ctmi_1649 ( .A1 ( ctmn_1244 ) , .A2 ( mem_12_[4] ) , 
    .A3 ( ctmn_1245 ) , .A4 ( mem_3_[4] ) , .A5 ( ctmn_1306_CDR1 ) , 
    .Y ( ctmn_1307_CDR1 ) ) ;
AO221X1_HVT ctmi_1650 ( .A1 ( ctmn_1248 ) , .A2 ( mem_1_[4] ) , 
    .A3 ( ctmn_1246 ) , .A4 ( mem_15_[4] ) , .A5 ( ctmn_1305 ) , 
    .Y ( ctmn_1306_CDR1 ) ) ;
AO221X1_HVT ctmi_1651 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[4] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[4] ) , .A5 ( ctmn_1304 ) , 
    .Y ( ctmn_1305 ) ) ;
AO22X1_HVT ctmi_1652 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[4] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[4] ) , .Y ( ctmn_1304 ) ) ;
AO222X1_HVT ctmi_1653 ( .A1 ( ctmn_1258 ) , .A2 ( mem_7_[4] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[4] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[4] ) , .Y ( ctmn_1308_CDR1 ) ) ;
AO221X2_HVT ctmi_640 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[4] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[4] ) , .A5 ( ctmn_283 ) , 
    .Y ( dout[4] ) ) ;
AO222X1_HVT ctmi_1655 ( .A1 ( ctmn_1240 ) , .A2 ( mem_11_[5] ) , 
    .A3 ( ctmn_1236 ) , .A4 ( mem_5_[5] ) , .A5 ( ctmn_1231 ) , 
    .A6 ( mem_2_[5] ) , .Y ( ctmn_1310 ) ) ;
CGLPPRX2_HVT clock_gate_count_reg ( .SE ( 1'b0 ) , 
    .EN ( clkgt_enable_net_0 ) , .CLK ( clk ) , 
    .GCLK ( clk_clock_gate_count_reg ) ) ;
OR3X1_HVT ctmi_641 ( .A1 ( ctmn_1307_CDR1 ) , .A2 ( ctmn_1308_CDR1 ) , 
    .A3 ( ctmn_1303 ) , .Y ( ctmn_283 ) ) ;
AO221X1_HVT ctmi_1657 ( .A1 ( ctmn_1244 ) , .A2 ( mem_12_[5] ) , 
    .A3 ( ctmn_1245 ) , .A4 ( mem_3_[5] ) , .A5 ( ctmn_1313 ) , 
    .Y ( ctmn_1314 ) ) ;
AO221X1_HVT ctmi_1658 ( .A1 ( ctmn_1246 ) , .A2 ( mem_15_[5] ) , 
    .A3 ( ctmn_1248 ) , .A4 ( mem_1_[5] ) , .A5 ( ctmn_1312 ) , 
    .Y ( ctmn_1313 ) ) ;
AO221X1_HVT ctmi_1659 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[5] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[5] ) , .A5 ( ctmn_1311 ) , 
    .Y ( ctmn_1312 ) ) ;
AO22X1_HVT ctmi_1660 ( .A1 ( ctmn_1252 ) , .A2 ( mem_13_[5] ) , 
    .A3 ( ctmn_1251 ) , .A4 ( mem_10_[5] ) , .Y ( ctmn_1311 ) ) ;
AO222X1_HVT ctmi_1661 ( .A1 ( ctmn_1258 ) , .A2 ( mem_7_[5] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[5] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[5] ) , .Y ( ctmn_1315 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_1 ( .SE ( 1'b0 ) , .EN ( N13 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_1 ) ) ;
AO221X2_HVT ctmi_638 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[5] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[5] ) , .A5 ( ctmn_282 ) , 
    .Y ( dout[5] ) ) ;
AO222X1_HVT ctmi_1663 ( .A1 ( ctmn_1231 ) , .A2 ( mem_2_[6] ) , 
    .A3 ( ctmn_1236 ) , .A4 ( mem_5_[6] ) , .A5 ( ctmn_1240 ) , 
    .A6 ( mem_11_[6] ) , .Y ( ctmn_1317_CDR1 ) ) ;
OR3X1_HVT ctmi_639 ( .A1 ( ctmn_1314 ) , .A2 ( ctmn_1315 ) , 
    .A3 ( ctmn_1310 ) , .Y ( ctmn_282 ) ) ;
AO221X1_HVT ctmi_1665 ( .A1 ( ctmn_1245 ) , .A2 ( mem_3_[6] ) , 
    .A3 ( ctmn_1244 ) , .A4 ( mem_12_[6] ) , .A5 ( ctmn_1320_CDR1 ) , 
    .Y ( ctmn_1321_CDR1 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_7 ( .SE ( 1'b0 ) , .EN ( N3 ) , .CLK ( clk ) , 
    .GCLK ( clk_clock_gate_mem_reg_7 ) ) ;
AO221X1_HVT ctmi_1666 ( .A1 ( ctmn_1248 ) , .A2 ( mem_1_[6] ) , 
    .A3 ( ctmn_1246 ) , .A4 ( mem_15_[6] ) , .A5 ( ctmn_1319 ) , 
    .Y ( ctmn_1320_CDR1 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_8 ( .SE ( 1'b0 ) , .EN ( N4 ) , .CLK ( clk ) , 
    .GCLK ( clk_clock_gate_mem_reg_8 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_4 ( .SE ( 1'b0 ) , .EN ( N17 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_4 ) ) ;
AO221X1_HVT ctmi_1667 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[6] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[6] ) , .A5 ( ctmn_1318 ) , 
    .Y ( ctmn_1319 ) ) ;
AO22X1_HVT ctmi_1668 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[6] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[6] ) , .Y ( ctmn_1318 ) ) ;
AO222X1_HVT ctmi_1669 ( .A1 ( ctmn_1259 ) , .A2 ( mem_9_[6] ) , 
    .A3 ( ctmn_1258 ) , .A4 ( mem_7_[6] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[6] ) , .Y ( ctmn_1322_CDR1 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_13 ( .SE ( 1'b0 ) , .EN ( N10 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_13 ) ) ;
AO221X2_HVT ctmi_636 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[6] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[6] ) , .A5 ( ctmn_281 ) , 
    .Y ( dout[6] ) ) ;
AO222X1_HVT ctmi_1671 ( .A1 ( ctmn_1240 ) , .A2 ( mem_11_[7] ) , 
    .A3 ( ctmn_1231 ) , .A4 ( mem_2_[7] ) , .A5 ( ctmn_1236 ) , 
    .A6 ( mem_5_[7] ) , .Y ( ctmn_1324_CDR1 ) ) ;
OR3X1_HVT ctmi_637 ( .A1 ( ctmn_1321_CDR1 ) , .A2 ( ctmn_1322_CDR1 ) , 
    .A3 ( ctmn_1317_CDR1 ) , .Y ( ctmn_281 ) ) ;
AO221X1_HVT ctmi_1673 ( .A1 ( ctmn_1244 ) , .A2 ( mem_12_[7] ) , 
    .A3 ( ctmn_1245 ) , .A4 ( mem_3_[7] ) , .A5 ( ctmn_1327_CDR1 ) , 
    .Y ( ctmn_1328_CDR1 ) ) ;
AO221X1_HVT ctmi_1674 ( .A1 ( ctmn_1248 ) , .A2 ( mem_1_[7] ) , 
    .A3 ( ctmn_1246 ) , .A4 ( mem_15_[7] ) , .A5 ( ctmn_1326 ) , 
    .Y ( ctmn_1327_CDR1 ) ) ;
AO221X1_HVT ctmi_1675 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[7] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[7] ) , .A5 ( ctmn_1325 ) , 
    .Y ( ctmn_1326 ) ) ;
AO22X1_HVT ctmi_1676 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[7] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[7] ) , .Y ( ctmn_1325 ) ) ;
AO222X1_HVT ctmi_1677 ( .A1 ( ctmn_1258 ) , .A2 ( mem_7_[7] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[7] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[7] ) , .Y ( ctmn_1329 ) ) ;
AO221X2_HVT ctmi_634 ( .A1 ( ctmn_1242 ) , .A2 ( mem_14_[7] ) , 
    .A3 ( ctmn_1257 ) , .A4 ( mem_4_[7] ) , .A5 ( ctmn_280_CDR1 ) , 
    .Y ( dout[7] ) ) ;
AO222X1_HVT ctmi_1679 ( .A1 ( ctmn_1231 ) , .A2 ( mem_2_[8] ) , 
    .A3 ( ctmn_1240 ) , .A4 ( mem_11_[8] ) , .A5 ( ctmn_1236 ) , 
    .A6 ( mem_5_[8] ) , .Y ( ctmn_1331 ) ) ;
OR3X1_HVT ctmi_635 ( .A1 ( ctmn_1328_CDR1 ) , .A2 ( ctmn_1329 ) , 
    .A3 ( ctmn_1324_CDR1 ) , .Y ( ctmn_280_CDR1 ) ) ;
AO221X1_HVT ctmi_1681 ( .A1 ( ctmn_1245 ) , .A2 ( mem_3_[8] ) , 
    .A3 ( ctmn_1244 ) , .A4 ( mem_12_[8] ) , .A5 ( ctmn_1334 ) , 
    .Y ( ctmn_1335 ) ) ;
AO221X1_HVT ctmi_1682 ( .A1 ( ctmn_1248 ) , .A2 ( mem_1_[8] ) , 
    .A3 ( ctmn_1246 ) , .A4 ( mem_15_[8] ) , .A5 ( ctmn_1333_CDR1 ) , 
    .Y ( ctmn_1334 ) ) ;
AO221X1_HVT ctmi_1683 ( .A1 ( ctmn_1250 ) , .A2 ( mem_8_[8] ) , 
    .A3 ( ctmn_1249 ) , .A4 ( mem_6_[8] ) , .A5 ( ctmn_1332 ) , 
    .Y ( ctmn_1333_CDR1 ) ) ;
AO22X1_HVT ctmi_1684 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[8] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[8] ) , .Y ( ctmn_1332 ) ) ;
AO222X1_HVT ctmi_1685 ( .A1 ( ctmn_1258 ) , .A2 ( mem_7_[8] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[8] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[8] ) , .Y ( ctmn_1336 ) ) ;
AO221X2_HVT ctmi_632 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[8] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[8] ) , .A5 ( ctmn_279 ) , 
    .Y ( dout[8] ) ) ;
AO222X1_HVT ctmi_1687 ( .A1 ( ctmn_1236 ) , .A2 ( mem_5_[9] ) , 
    .A3 ( ctmn_1240 ) , .A4 ( mem_11_[9] ) , .A5 ( ctmn_1231 ) , 
    .A6 ( mem_2_[9] ) , .Y ( ctmn_1338_CDR1 ) ) ;
OR3X1_HVT ctmi_633 ( .A1 ( ctmn_1335 ) , .A2 ( ctmn_1336 ) , 
    .A3 ( ctmn_1331 ) , .Y ( ctmn_279 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_2 ( .SE ( 1'b0 ) , .EN ( N14 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_2 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_3 ( .SE ( 1'b0 ) , .EN ( N16 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_3 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_5 ( .SE ( 1'b0 ) , .EN ( N18 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_5 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_6 ( .SE ( 1'b0 ) , .EN ( N21 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_6 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_9 ( .SE ( 1'b0 ) , .EN ( N5 ) , .CLK ( clk ) , 
    .GCLK ( clk_clock_gate_mem_reg_9 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_10 ( .SE ( 1'b0 ) , .EN ( N6 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_10 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_11 ( .SE ( 1'b0 ) , .EN ( N7 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_11 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_12 ( .SE ( 1'b0 ) , .EN ( N9 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_12 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_14 ( .SE ( 1'b0 ) , .EN ( N11 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_14 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_15 ( .SE ( 1'b0 ) , .EN ( N12 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_15 ) ) ;
CGLPPRX2_HVT clock_gate_rd_ptr_reg ( .SE ( 1'b0 ) , .EN ( N28 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_rd_ptr_reg ) ) ;
CGLPPRX2_HVT clock_gate_wr_ptr_reg ( .SE ( 1'b0 ) , .EN ( N23 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_wr_ptr_reg ) ) ;
AO221X1_HVT ctmi_1689 ( .A1 ( ctmn_1245 ) , .A2 ( mem_3_[9] ) , 
    .A3 ( ctmn_1244 ) , .A4 ( mem_12_[9] ) , .A5 ( ctmn_1341 ) , 
    .Y ( ctmn_1342_CDR1 ) ) ;
AO221X1_HVT ctmi_1690 ( .A1 ( ctmn_1248 ) , .A2 ( mem_1_[9] ) , 
    .A3 ( ctmn_1246 ) , .A4 ( mem_15_[9] ) , .A5 ( ctmn_1340 ) , 
    .Y ( ctmn_1341 ) ) ;
AO221X1_HVT ctmi_1691 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[9] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[9] ) , .A5 ( ctmn_1339 ) , 
    .Y ( ctmn_1340 ) ) ;
AO22X1_HVT ctmi_1692 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[9] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[9] ) , .Y ( ctmn_1339 ) ) ;
AO222X1_HVT ctmi_1693 ( .A1 ( ctmn_1258 ) , .A2 ( mem_7_[9] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[9] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[9] ) , .Y ( ctmn_1343 ) ) ;
AO221X2_HVT ctmi_630 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[9] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[9] ) , .A5 ( ctmn_278 ) , 
    .Y ( dout[9] ) ) ;
AO222X1_HVT ctmi_1695 ( .A1 ( ctmn_1240 ) , .A2 ( mem_11_[10] ) , 
    .A3 ( ctmn_1236 ) , .A4 ( mem_5_[10] ) , .A5 ( ctmn_1231 ) , 
    .A6 ( mem_2_[10] ) , .Y ( ctmn_1345_CDR1 ) ) ;
OR3X1_HVT ctmi_631 ( .A1 ( ctmn_1342_CDR1 ) , .A2 ( ctmn_1343 ) , 
    .A3 ( ctmn_1338_CDR1 ) , .Y ( ctmn_278 ) ) ;
AO221X1_HVT ctmi_1697 ( .A1 ( ctmn_1245 ) , .A2 ( mem_3_[10] ) , 
    .A3 ( ctmn_1244 ) , .A4 ( mem_12_[10] ) , .A5 ( ctmn_1348_CDR1 ) , 
    .Y ( ctmn_1349_CDR1 ) ) ;
AO221X1_HVT ctmi_1698 ( .A1 ( ctmn_1246 ) , .A2 ( mem_15_[10] ) , 
    .A3 ( ctmn_1248 ) , .A4 ( mem_1_[10] ) , .A5 ( ctmn_1347_CDR1 ) , 
    .Y ( ctmn_1348_CDR1 ) ) ;
AO221X1_HVT ctmi_1699 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[10] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[10] ) , .A5 ( ctmn_1346_CDR1 ) , 
    .Y ( ctmn_1347_CDR1 ) ) ;
AO22X1_HVT ctmi_1700 ( .A1 ( ctmn_1252 ) , .A2 ( mem_13_[10] ) , 
    .A3 ( ctmn_1251 ) , .A4 ( mem_10_[10] ) , .Y ( ctmn_1346_CDR1 ) ) ;
AO222X1_HVT ctmi_1701 ( .A1 ( ctmn_1258 ) , .A2 ( mem_7_[10] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[10] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[10] ) , .Y ( ctmn_1350 ) ) ;
AO221X2_HVT ctmi_628 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[10] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[10] ) , .A5 ( ctmn_277 ) , 
    .Y ( dout[10] ) ) ;
AO222X1_HVT ctmi_1703 ( .A1 ( ctmn_1231 ) , .A2 ( mem_2_[11] ) , 
    .A3 ( ctmn_1240 ) , .A4 ( mem_11_[11] ) , .A5 ( ctmn_1236 ) , 
    .A6 ( mem_5_[11] ) , .Y ( ctmn_1352_CDR1 ) ) ;
OR3X1_HVT ctmi_629 ( .A1 ( ctmn_1349_CDR1 ) , .A2 ( ctmn_1350 ) , 
    .A3 ( ctmn_1345_CDR1 ) , .Y ( ctmn_277 ) ) ;
AO221X1_HVT ctmi_1705 ( .A1 ( ctmn_1245 ) , .A2 ( mem_3_[11] ) , 
    .A3 ( ctmn_1244 ) , .A4 ( mem_12_[11] ) , .A5 ( ctmn_1355_CDR1 ) , 
    .Y ( ctmn_1356_CDR1 ) ) ;
AO221X1_HVT ctmi_1706 ( .A1 ( ctmn_1246 ) , .A2 ( mem_15_[11] ) , 
    .A3 ( ctmn_1248 ) , .A4 ( mem_1_[11] ) , .A5 ( ctmn_1354_CDR1 ) , 
    .Y ( ctmn_1355_CDR1 ) ) ;
AO221X1_HVT ctmi_1707 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[11] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[11] ) , .A5 ( ctmn_1353_CDR1 ) , 
    .Y ( ctmn_1354_CDR1 ) ) ;
AO22X1_HVT ctmi_1708 ( .A1 ( ctmn_1252 ) , .A2 ( mem_13_[11] ) , 
    .A3 ( ctmn_1251 ) , .A4 ( mem_10_[11] ) , .Y ( ctmn_1353_CDR1 ) ) ;
AO222X1_HVT ctmi_1709 ( .A1 ( ctmn_1260 ) , .A2 ( mem_0_[11] ) , 
    .A3 ( ctmn_1258 ) , .A4 ( mem_7_[11] ) , .A5 ( ctmn_1259 ) , 
    .A6 ( mem_9_[11] ) , .Y ( ctmn_1357_CDR1 ) ) ;
AO221X2_HVT ctmi_626 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[11] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[11] ) , .A5 ( ctmn_276 ) , 
    .Y ( dout[11] ) ) ;
AO222X1_HVT ctmi_1711 ( .A1 ( ctmn_1240 ) , .A2 ( mem_11_[12] ) , 
    .A3 ( ctmn_1236 ) , .A4 ( mem_5_[12] ) , .A5 ( ctmn_1231 ) , 
    .A6 ( mem_2_[12] ) , .Y ( ctmn_1359 ) ) ;
OR3X1_HVT ctmi_627 ( .A1 ( ctmn_1356_CDR1 ) , .A2 ( ctmn_1357_CDR1 ) , 
    .A3 ( ctmn_1352_CDR1 ) , .Y ( ctmn_276 ) ) ;
AO221X1_HVT ctmi_1713 ( .A1 ( ctmn_1244 ) , .A2 ( mem_12_[12] ) , 
    .A3 ( ctmn_1245 ) , .A4 ( mem_3_[12] ) , .A5 ( ctmn_1362 ) , 
    .Y ( ctmn_1363 ) ) ;
AO221X1_HVT ctmi_1714 ( .A1 ( ctmn_1246 ) , .A2 ( mem_15_[12] ) , 
    .A3 ( ctmn_1248 ) , .A4 ( mem_1_[12] ) , .A5 ( ctmn_1361 ) , 
    .Y ( ctmn_1362 ) ) ;
AO221X1_HVT ctmi_1715 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[12] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[12] ) , .A5 ( ctmn_1360 ) , 
    .Y ( ctmn_1361 ) ) ;
AO22X1_HVT ctmi_1716 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[12] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[12] ) , .Y ( ctmn_1360 ) ) ;
AO222X1_HVT ctmi_1717 ( .A1 ( ctmn_1258 ) , .A2 ( mem_7_[12] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[12] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[12] ) , .Y ( ctmn_1364 ) ) ;
AO221X2_HVT ctmi_624 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[12] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[12] ) , .A5 ( ctmn_275 ) , 
    .Y ( dout[12] ) ) ;
AO222X1_HVT ctmi_1719 ( .A1 ( ctmn_1231 ) , .A2 ( mem_2_[13] ) , 
    .A3 ( ctmn_1240 ) , .A4 ( mem_11_[13] ) , .A5 ( ctmn_1236 ) , 
    .A6 ( mem_5_[13] ) , .Y ( ctmn_1366_CDR1 ) ) ;
OR3X1_HVT ctmi_625 ( .A1 ( ctmn_1363 ) , .A2 ( ctmn_1364 ) , 
    .A3 ( ctmn_1359 ) , .Y ( ctmn_275 ) ) ;
AO221X1_HVT ctmi_1721 ( .A1 ( ctmn_1245 ) , .A2 ( mem_3_[13] ) , 
    .A3 ( ctmn_1244 ) , .A4 ( mem_12_[13] ) , .A5 ( ctmn_1369_CDR1 ) , 
    .Y ( ctmn_1370_CDR1 ) ) ;
AO221X1_HVT ctmi_1722 ( .A1 ( ctmn_1246 ) , .A2 ( mem_15_[13] ) , 
    .A3 ( ctmn_1248 ) , .A4 ( mem_1_[13] ) , .A5 ( ctmn_1368_CDR1 ) , 
    .Y ( ctmn_1369_CDR1 ) ) ;
AO221X1_HVT ctmi_1723 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[13] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[13] ) , .A5 ( ctmn_1367_CDR1 ) , 
    .Y ( ctmn_1368_CDR1 ) ) ;
AO22X1_HVT ctmi_1724 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[13] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[13] ) , .Y ( ctmn_1367_CDR1 ) ) ;
AO222X1_HVT ctmi_1725 ( .A1 ( ctmn_1260 ) , .A2 ( mem_0_[13] ) , 
    .A3 ( ctmn_1258 ) , .A4 ( mem_7_[13] ) , .A5 ( ctmn_1259 ) , 
    .A6 ( mem_9_[13] ) , .Y ( ctmn_1371_CDR1 ) ) ;
AO221X2_HVT ctmi_622 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[13] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[13] ) , .A5 ( ctmn_274 ) , 
    .Y ( dout[13] ) ) ;
AO222X1_HVT ctmi_1727 ( .A1 ( ctmn_1240 ) , .A2 ( mem_11_[14] ) , 
    .A3 ( ctmn_1231 ) , .A4 ( mem_2_[14] ) , .A5 ( ctmn_1236 ) , 
    .A6 ( mem_5_[14] ) , .Y ( ctmn_1373_CDR1 ) ) ;
OR3X1_HVT ctmi_623 ( .A1 ( ctmn_1370_CDR1 ) , .A2 ( ctmn_1371_CDR1 ) , 
    .A3 ( ctmn_1366_CDR1 ) , .Y ( ctmn_274 ) ) ;
AO221X1_HVT ctmi_1729 ( .A1 ( ctmn_1244 ) , .A2 ( mem_12_[14] ) , 
    .A3 ( ctmn_1245 ) , .A4 ( mem_3_[14] ) , .A5 ( ctmn_1376_CDR1 ) , 
    .Y ( ctmn_1377_CDR1 ) ) ;
AO221X1_HVT ctmi_1730 ( .A1 ( ctmn_1246 ) , .A2 ( mem_15_[14] ) , 
    .A3 ( ctmn_1248 ) , .A4 ( mem_1_[14] ) , .A5 ( ctmn_1375_CDR1 ) , 
    .Y ( ctmn_1376_CDR1 ) ) ;
AO221X1_HVT ctmi_1731 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[14] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[14] ) , .A5 ( ctmn_1374_CDR1 ) , 
    .Y ( ctmn_1375_CDR1 ) ) ;
AO22X1_HVT ctmi_1732 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[14] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[14] ) , .Y ( ctmn_1374_CDR1 ) ) ;
AO222X1_HVT ctmi_1733 ( .A1 ( ctmn_1258 ) , .A2 ( mem_7_[14] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[14] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[14] ) , .Y ( ctmn_1378 ) ) ;
AO221X2_HVT ctmi_620 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[14] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[14] ) , .A5 ( ctmn_273 ) , 
    .Y ( dout[14] ) ) ;
AO222X1_HVT ctmi_1735 ( .A1 ( ctmn_1231 ) , .A2 ( mem_2_[15] ) , 
    .A3 ( ctmn_1240 ) , .A4 ( mem_11_[15] ) , .A5 ( ctmn_1259 ) , 
    .A6 ( mem_9_[15] ) , .Y ( ctmn_1380_CDR1 ) ) ;
OR3X1_HVT ctmi_621 ( .A1 ( ctmn_1377_CDR1 ) , .A2 ( ctmn_1378 ) , 
    .A3 ( ctmn_1373_CDR1 ) , .Y ( ctmn_273 ) ) ;
AO221X1_HVT ctmi_1737 ( .A1 ( ctmn_1244 ) , .A2 ( mem_12_[15] ) , 
    .A3 ( ctmn_1245 ) , .A4 ( mem_3_[15] ) , .A5 ( ctmn_1383_CDR1 ) , 
    .Y ( ctmn_1384_CDR1 ) ) ;
AO221X1_HVT ctmi_1738 ( .A1 ( ctmn_1248 ) , .A2 ( mem_1_[15] ) , 
    .A3 ( ctmn_1246 ) , .A4 ( mem_15_[15] ) , .A5 ( ctmn_1382_CDR1 ) , 
    .Y ( ctmn_1383_CDR1 ) ) ;
AO221X1_HVT ctmi_1739 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[15] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[15] ) , .A5 ( ctmn_1381_CDR1 ) , 
    .Y ( ctmn_1382_CDR1 ) ) ;
AO22X1_HVT ctmi_1740 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[15] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[15] ) , .Y ( ctmn_1381_CDR1 ) ) ;
AO222X1_HVT ctmi_1741 ( .A1 ( ctmn_1258 ) , .A2 ( mem_7_[15] ) , 
    .A3 ( ctmn_1236 ) , .A4 ( mem_5_[15] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[15] ) , .Y ( ctmn_1385_CDR1 ) ) ;
SDFFX1_HVT mem_reg_0__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[15] ) ) ;
AO222X1_HVT ctmi_1629 ( .A1 ( ctmn_1258 ) , .A2 ( mem_7_[1] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[1] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[1] ) , .Y ( ctmn_1287 ) ) ;
AO222X1_HVT ctmi_1547 ( .A1 ( mem_2_[0] ) , .A2 ( ctmn_1231 ) , 
    .A3 ( mem_5_[0] ) , .A4 ( ctmn_1236 ) , .A5 ( mem_11_[0] ) , 
    .A6 ( ctmn_1240 ) , .Y ( ctmn_1241 ) ) ;
INVX0_HVT ctmi_806 ( .A ( N32 ) , .Y ( clkgt_enable_net_1 ) ) ;
AND2X4_HVT ctmi_1548 ( .A1 ( ctmn_1228 ) , .A2 ( phfnn_476 ) , 
    .Y ( ctmn_1231 ) ) ;
AND2X1_HVT ctmi_1549 ( .A1 ( ctmn_1226 ) , .A2 ( ctmn_1227 ) , 
    .Y ( ctmn_1228 ) ) ;
OR3X1_HVT ctmi_619 ( .A1 ( ctmn_1384_CDR1 ) , .A2 ( ctmn_1385_CDR1 ) , 
    .A3 ( ctmn_1380_CDR1 ) , .Y ( ctmn_272 ) ) ;
INVX0_HVT ctmi_30 ( .A ( ctmn_1222 ) , .Y ( empty ) ) ;
NAND2X0_HVT ctmi_1552 ( .A1 ( rd_ptr[1] ) , .A2 ( N32 ) , .Y ( ctmn_1229 ) ) ;
SDFFX1_HVT mem_reg_0__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[14] ) ) ;
NOR4X1_HVT ctmi_1534 ( .A1 ( count[1] ) , .A2 ( count[0] ) , 
    .A3 ( count[3] ) , .A4 ( count[2] ) , .Y ( ctmn_1220 ) ) ;
INVX0_HVT ctmi_31 ( .A ( ctmn_1223 ) , .Y ( full ) ) ;
INVX0_HVT phfnr_buf_988 ( .A ( ctmn_1389 ) , .Y ( phfnn_481 ) ) ;
AND3X4_HVT ctmi_1570 ( .A1 ( rd_ptr[3] ) , .A2 ( rd_ptr[2] ) , 
    .A3 ( phfnn_477 ) , .Y ( ctmn_1246 ) ) ;
AND2X4_HVT ctmi_1554 ( .A1 ( ctmn_1232 ) , .A2 ( phfnn_479 ) , 
    .Y ( ctmn_1236 ) ) ;
AND2X1_HVT ctmi_1555 ( .A1 ( ctmn_1226 ) , .A2 ( rd_ptr[2] ) , 
    .Y ( ctmn_1232 ) ) ;
NAND2X0_HVT ctmi_1556 ( .A1 ( rd_ptr[0] ) , .A2 ( ctmn_1233 ) , 
    .Y ( ctmn_1234 ) ) ;
CGLPPRX2_HVT clock_gate_wr_ptr_reg_18 ( .SE ( 1'b0 ) , 
    .EN ( clkgt_enable_net_3 ) , .CLK ( clk_clock_gate_wr_ptr_reg ) , 
    .GCLK ( clk_clock_gate_wr_ptr_reg_clock_gate_wr_ptr_reg_18 ) ) ;
INVX0_HVT ctmi_807 ( .A ( N27 ) , .Y ( clkgt_enable_net_3 ) ) ;
AND2X4_HVT ctmi_1559 ( .A1 ( phfnn_477 ) , .A2 ( ctmn_1239 ) , 
    .Y ( ctmn_1240 ) ) ;
NAND2X0_HVT ctmi_1560 ( .A1 ( rd_ptr[0] ) , .A2 ( rd_ptr[1] ) , 
    .Y ( ctmn_1237 ) ) ;
AND2X1_HVT ctmi_1562 ( .A1 ( ctmn_1227 ) , .A2 ( rd_ptr[3] ) , 
    .Y ( ctmn_1239 ) ) ;
AND3X4_HVT ctmi_1563 ( .A1 ( rd_ptr[3] ) , .A2 ( rd_ptr[2] ) , 
    .A3 ( phfnn_476 ) , .Y ( ctmn_1242 ) ) ;
AO221X1_HVT ctmi_1565 ( .A1 ( mem_3_[0] ) , .A2 ( ctmn_1245 ) , 
    .A3 ( mem_12_[0] ) , .A4 ( ctmn_1244 ) , .A5 ( ctmn_1255 ) , 
    .Y ( ctmn_1256 ) ) ;
AND3X4_HVT ctmi_1566 ( .A1 ( rd_ptr[3] ) , .A2 ( rd_ptr[2] ) , 
    .A3 ( ctmn_1243 ) , .Y ( ctmn_1244 ) ) ;
AND2X1_HVT ctmi_1567 ( .A1 ( N32 ) , .A2 ( ctmn_1233 ) , .Y ( ctmn_1243 ) ) ;
AND2X4_HVT ctmi_1568 ( .A1 ( phfnn_477 ) , .A2 ( ctmn_1228 ) , 
    .Y ( ctmn_1245 ) ) ;
AO221X1_HVT ctmi_1569 ( .A1 ( mem_1_[0] ) , .A2 ( ctmn_1248 ) , 
    .A3 ( mem_15_[0] ) , .A4 ( ctmn_1246 ) , .A5 ( ctmn_1254 ) , 
    .Y ( ctmn_1255 ) ) ;
AND2X4_HVT ctmi_1572 ( .A1 ( phfnn_479 ) , .A2 ( ctmn_1228 ) , 
    .Y ( ctmn_1248 ) ) ;
AO221X1_HVT ctmi_1573 ( .A1 ( mem_6_[0] ) , .A2 ( ctmn_1249 ) , 
    .A3 ( mem_8_[0] ) , .A4 ( ctmn_1250 ) , .A5 ( ctmn_1253 ) , 
    .Y ( ctmn_1254 ) ) ;
AND2X4_HVT ctmi_1574 ( .A1 ( ctmn_1232 ) , .A2 ( phfnn_476 ) , 
    .Y ( ctmn_1249 ) ) ;
AND2X4_HVT ctmi_1575 ( .A1 ( ctmn_1243 ) , .A2 ( ctmn_1239 ) , 
    .Y ( ctmn_1250 ) ) ;
AO22X1_HVT ctmi_1576 ( .A1 ( mem_10_[0] ) , .A2 ( ctmn_1251 ) , 
    .A3 ( mem_13_[0] ) , .A4 ( ctmn_1252 ) , .Y ( ctmn_1253 ) ) ;
AND2X4_HVT ctmi_1577 ( .A1 ( ctmn_1239 ) , .A2 ( phfnn_476 ) , 
    .Y ( ctmn_1251 ) ) ;
AND3X4_HVT ctmi_1578 ( .A1 ( rd_ptr[3] ) , .A2 ( rd_ptr[2] ) , 
    .A3 ( phfnn_479 ) , .Y ( ctmn_1252 ) ) ;
AND2X4_HVT ctmi_1579 ( .A1 ( ctmn_1232 ) , .A2 ( ctmn_1243 ) , 
    .Y ( ctmn_1257 ) ) ;
AO222X1_HVT ctmi_1580 ( .A1 ( mem_7_[0] ) , .A2 ( ctmn_1258 ) , 
    .A3 ( mem_9_[0] ) , .A4 ( ctmn_1259 ) , .A5 ( mem_0_[0] ) , 
    .A6 ( ctmn_1260 ) , .Y ( ctmn_1261 ) ) ;
AND2X4_HVT ctmi_1581 ( .A1 ( ctmn_1232 ) , .A2 ( phfnn_477 ) , 
    .Y ( ctmn_1258 ) ) ;
AND2X4_HVT ctmi_1582 ( .A1 ( phfnn_479 ) , .A2 ( ctmn_1239 ) , 
    .Y ( ctmn_1259 ) ) ;
AND2X4_HVT ctmi_1583 ( .A1 ( ctmn_1243 ) , .A2 ( ctmn_1228 ) , 
    .Y ( ctmn_1260 ) ) ;
endmodule


module fifo_sync_WIDTH16_DEPTH16_0 ( clk , rst_n , wr_en , din , rd_en , 
    dout , full , empty , ctmn_1222 , HFSNET_2 ) ;
input  clk ;
input  rst_n ;
input  wr_en ;
input  [15:0] din ;
input  rd_en ;
output [15:0] dout ;
output full ;
output empty ;
output ctmn_1222 ;
input  HFSNET_2 ;

wire [15:0] mem_0_ ;
wire [15:0] mem_1_ ;
wire [15:0] mem_2_ ;
wire [15:0] mem_3_ ;
wire [15:0] mem_4_ ;
wire [15:0] mem_5_ ;
wire [15:0] mem_6_ ;
wire [15:0] mem_7_ ;
wire [15:0] mem_8_ ;
wire [15:0] mem_9_ ;
wire [15:0] mem_10_ ;
wire [15:0] mem_11_ ;
wire [15:0] mem_12_ ;
wire [15:0] mem_13_ ;
wire [15:0] mem_14_ ;
wire [15:0] mem_15_ ;
wire [3:0] wr_ptr ;
wire [3:0] rd_ptr ;
wire [4:0] count ;

AO22X1_HVT ctmi_1628 ( .A1 ( mem_13_[1] ) , .A2 ( ctmn_1252 ) , 
    .A3 ( mem_10_[1] ) , .A4 ( ctmn_1251 ) , .Y ( ctmn_1283_CDR1 ) ) ;
SDFFX1_HVT mem_reg_0__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[13] ) ) ;
SDFFX1_HVT mem_reg_0__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[12] ) ) ;
SDFFX1_HVT mem_reg_0__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[11] ) ) ;
SDFFX1_HVT mem_reg_0__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[10] ) ) ;
SDFFX1_HVT mem_reg_0__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[9] ) ) ;
SDFFX1_HVT mem_reg_0__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[8] ) ) ;
SDFFX1_HVT mem_reg_0__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[7] ) ) ;
SDFFX1_HVT mem_reg_0__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[6] ) ) ;
SDFFX1_HVT mem_reg_0__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[5] ) ) ;
SDFFX1_HVT mem_reg_0__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[4] ) ) ;
SDFFX1_HVT mem_reg_0__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[3] ) ) ;
SDFFX1_HVT mem_reg_0__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[2] ) ) ;
SDFFX1_HVT mem_reg_0__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[1] ) ) ;
SDFFX1_HVT mem_reg_0__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[0] ) ) ;
SDFFX1_HVT mem_reg_1__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[15] ) ) ;
SDFFX1_HVT mem_reg_1__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[14] ) ) ;
SDFFX1_HVT mem_reg_1__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[13] ) ) ;
SDFFX1_HVT mem_reg_1__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[12] ) ) ;
SDFFX1_HVT mem_reg_1__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[11] ) ) ;
SDFFX1_HVT mem_reg_1__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[10] ) ) ;
SDFFX1_HVT mem_reg_1__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[9] ) ) ;
SDFFX1_HVT mem_reg_1__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[8] ) ) ;
SDFFX1_HVT mem_reg_1__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[7] ) ) ;
SDFFX1_HVT mem_reg_1__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[6] ) ) ;
SDFFX1_HVT mem_reg_1__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[5] ) ) ;
SDFFX1_HVT mem_reg_1__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[4] ) ) ;
SDFFX1_HVT mem_reg_1__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[3] ) ) ;
SDFFX1_HVT mem_reg_1__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[2] ) ) ;
SDFFX1_HVT mem_reg_1__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[1] ) ) ;
SDFFX1_HVT mem_reg_1__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_7 ) , .Q ( mem_1_[0] ) ) ;
SDFFX1_HVT mem_reg_2__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[15] ) ) ;
SDFFX1_HVT mem_reg_2__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[14] ) ) ;
SDFFX1_HVT mem_reg_2__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[13] ) ) ;
SDFFX1_HVT mem_reg_2__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[12] ) ) ;
SDFFX1_HVT mem_reg_2__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[11] ) ) ;
SDFFX1_HVT mem_reg_2__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[10] ) ) ;
SDFFX1_HVT mem_reg_2__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[9] ) ) ;
SDFFX1_HVT mem_reg_2__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[8] ) ) ;
SDFFX1_HVT mem_reg_2__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[7] ) ) ;
SDFFX1_HVT mem_reg_2__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[6] ) ) ;
SDFFX1_HVT mem_reg_2__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[5] ) ) ;
SDFFX1_HVT mem_reg_2__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[4] ) ) ;
SDFFX1_HVT mem_reg_2__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[3] ) ) ;
SDFFX1_HVT mem_reg_2__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[2] ) ) ;
SDFFX1_HVT mem_reg_2__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[1] ) ) ;
SDFFX1_HVT mem_reg_2__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_8 ) , .Q ( mem_2_[0] ) ) ;
SDFFX1_HVT mem_reg_3__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[15] ) ) ;
SDFFX1_HVT mem_reg_3__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[14] ) ) ;
SDFFX1_HVT mem_reg_3__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[13] ) ) ;
SDFFX1_HVT mem_reg_3__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[12] ) ) ;
SDFFX1_HVT mem_reg_3__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[11] ) ) ;
SDFFX1_HVT mem_reg_3__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[10] ) ) ;
SDFFX1_HVT mem_reg_3__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[9] ) ) ;
SDFFX1_HVT mem_reg_3__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[8] ) ) ;
SDFFX1_HVT mem_reg_3__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[7] ) ) ;
SDFFX1_HVT mem_reg_3__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[6] ) ) ;
SDFFX1_HVT mem_reg_3__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[5] ) ) ;
SDFFX1_HVT mem_reg_3__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[4] ) ) ;
SDFFX1_HVT mem_reg_3__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[3] ) ) ;
SDFFX1_HVT mem_reg_3__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[2] ) ) ;
SDFFX1_HVT mem_reg_3__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[1] ) ) ;
SDFFX1_HVT mem_reg_3__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_9 ) , .Q ( mem_3_[0] ) ) ;
SDFFX1_HVT mem_reg_4__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[15] ) ) ;
SDFFX1_HVT mem_reg_4__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[14] ) ) ;
SDFFX1_HVT mem_reg_4__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[13] ) ) ;
SDFFX1_HVT mem_reg_4__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[12] ) ) ;
SDFFX1_HVT mem_reg_4__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[11] ) ) ;
SDFFX1_HVT mem_reg_4__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[10] ) ) ;
SDFFX1_HVT mem_reg_4__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[9] ) ) ;
SDFFX1_HVT mem_reg_4__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[8] ) ) ;
SDFFX1_HVT mem_reg_4__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[7] ) ) ;
SDFFX1_HVT mem_reg_4__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[6] ) ) ;
SDFFX1_HVT mem_reg_4__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[5] ) ) ;
SDFFX1_HVT mem_reg_4__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[4] ) ) ;
SDFFX1_HVT mem_reg_4__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[3] ) ) ;
SDFFX1_HVT mem_reg_4__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[2] ) ) ;
SDFFX1_HVT mem_reg_4__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[1] ) ) ;
SDFFX1_HVT mem_reg_4__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_10 ) , .Q ( mem_4_[0] ) ) ;
SDFFX1_HVT mem_reg_5__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[15] ) ) ;
SDFFX1_HVT mem_reg_5__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[14] ) ) ;
SDFFX1_HVT mem_reg_5__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[13] ) ) ;
SDFFX1_HVT mem_reg_5__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[12] ) ) ;
SDFFX1_HVT mem_reg_5__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[11] ) ) ;
SDFFX1_HVT mem_reg_5__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[10] ) ) ;
SDFFX1_HVT mem_reg_5__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[9] ) ) ;
SDFFX1_HVT mem_reg_5__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[8] ) ) ;
SDFFX1_HVT mem_reg_5__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[7] ) ) ;
SDFFX1_HVT mem_reg_5__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[6] ) ) ;
SDFFX1_HVT mem_reg_5__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[5] ) ) ;
SDFFX1_HVT mem_reg_5__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[4] ) ) ;
SDFFX1_HVT mem_reg_5__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[3] ) ) ;
SDFFX1_HVT mem_reg_5__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[2] ) ) ;
SDFFX1_HVT mem_reg_5__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[1] ) ) ;
SDFFX1_HVT mem_reg_5__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_11 ) , .Q ( mem_5_[0] ) ) ;
SDFFX1_HVT mem_reg_6__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[15] ) ) ;
SDFFX1_HVT mem_reg_6__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[14] ) ) ;
SDFFX1_HVT mem_reg_6__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[13] ) ) ;
SDFFX1_HVT mem_reg_6__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[12] ) ) ;
SDFFX1_HVT mem_reg_6__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[11] ) ) ;
SDFFX1_HVT mem_reg_6__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[10] ) ) ;
SDFFX1_HVT mem_reg_6__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[9] ) ) ;
SDFFX1_HVT mem_reg_6__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[8] ) ) ;
SDFFX1_HVT mem_reg_6__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[7] ) ) ;
SDFFX1_HVT mem_reg_6__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[6] ) ) ;
SDFFX1_HVT mem_reg_6__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[5] ) ) ;
SDFFX1_HVT mem_reg_6__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[4] ) ) ;
SDFFX1_HVT mem_reg_6__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[3] ) ) ;
SDFFX1_HVT mem_reg_6__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[2] ) ) ;
SDFFX1_HVT mem_reg_6__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[1] ) ) ;
SDFFX1_HVT mem_reg_6__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_12 ) , .Q ( mem_6_[0] ) ) ;
SDFFX1_HVT mem_reg_7__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[15] ) ) ;
SDFFX1_HVT mem_reg_7__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[14] ) ) ;
SDFFX1_HVT mem_reg_7__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[13] ) ) ;
SDFFX1_HVT mem_reg_7__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[12] ) ) ;
SDFFX1_HVT mem_reg_7__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[11] ) ) ;
SDFFX1_HVT mem_reg_7__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[10] ) ) ;
SDFFX1_HVT mem_reg_7__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[9] ) ) ;
SDFFX1_HVT mem_reg_7__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[8] ) ) ;
SDFFX1_HVT mem_reg_7__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[7] ) ) ;
SDFFX1_HVT mem_reg_7__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[6] ) ) ;
SDFFX1_HVT mem_reg_7__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[5] ) ) ;
SDFFX1_HVT mem_reg_7__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[4] ) ) ;
SDFFX1_HVT mem_reg_7__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[3] ) ) ;
SDFFX1_HVT mem_reg_7__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[2] ) ) ;
SDFFX1_HVT mem_reg_7__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[1] ) ) ;
SDFFX1_HVT mem_reg_7__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_13 ) , .Q ( mem_7_[0] ) ) ;
SDFFX1_HVT mem_reg_8__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[15] ) ) ;
SDFFX1_HVT mem_reg_8__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[14] ) ) ;
SDFFX1_HVT mem_reg_8__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[13] ) ) ;
SDFFX1_HVT mem_reg_8__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[12] ) ) ;
SDFFX1_HVT mem_reg_8__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[11] ) ) ;
SDFFX1_HVT mem_reg_8__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[10] ) ) ;
SDFFX1_HVT mem_reg_8__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[9] ) ) ;
SDFFX1_HVT mem_reg_8__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[8] ) ) ;
SDFFX1_HVT mem_reg_8__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[7] ) ) ;
SDFFX1_HVT mem_reg_8__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[6] ) ) ;
SDFFX1_HVT mem_reg_8__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[5] ) ) ;
SDFFX1_HVT mem_reg_8__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[4] ) ) ;
SDFFX1_HVT mem_reg_8__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[3] ) ) ;
SDFFX1_HVT mem_reg_8__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[2] ) ) ;
SDFFX1_HVT mem_reg_8__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[1] ) ) ;
SDFFX1_HVT mem_reg_8__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_14 ) , .Q ( mem_8_[0] ) ) ;
SDFFX1_HVT mem_reg_9__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[15] ) ) ;
SDFFX1_HVT mem_reg_9__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[14] ) ) ;
SDFFX1_HVT mem_reg_9__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[13] ) ) ;
SDFFX1_HVT mem_reg_9__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[12] ) ) ;
SDFFX1_HVT mem_reg_9__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[11] ) ) ;
SDFFX1_HVT mem_reg_9__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[10] ) ) ;
SDFFX1_HVT mem_reg_9__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[9] ) ) ;
SDFFX1_HVT mem_reg_9__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[8] ) ) ;
SDFFX1_HVT mem_reg_9__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[7] ) ) ;
SDFFX1_HVT mem_reg_9__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[6] ) ) ;
SDFFX1_HVT mem_reg_9__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[5] ) ) ;
SDFFX1_HVT mem_reg_9__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[4] ) ) ;
SDFFX1_HVT mem_reg_9__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[3] ) ) ;
SDFFX1_HVT mem_reg_9__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[2] ) ) ;
SDFFX1_HVT mem_reg_9__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[1] ) ) ;
SDFFX1_HVT mem_reg_9__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_15 ) , .Q ( mem_9_[0] ) ) ;
SDFFX1_HVT mem_reg_10__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[15] ) ) ;
SDFFX1_HVT mem_reg_10__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[14] ) ) ;
SDFFX1_HVT mem_reg_10__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[13] ) ) ;
SDFFX1_HVT mem_reg_10__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[12] ) ) ;
SDFFX1_HVT mem_reg_10__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[11] ) ) ;
SDFFX1_HVT mem_reg_10__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[10] ) ) ;
SDFFX1_HVT mem_reg_10__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[9] ) ) ;
SDFFX1_HVT mem_reg_10__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[8] ) ) ;
SDFFX1_HVT mem_reg_10__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[7] ) ) ;
SDFFX1_HVT mem_reg_10__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[6] ) ) ;
SDFFX1_HVT mem_reg_10__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[5] ) ) ;
SDFFX1_HVT mem_reg_10__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[4] ) ) ;
SDFFX1_HVT mem_reg_10__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[3] ) ) ;
SDFFX1_HVT mem_reg_10__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[2] ) ) ;
SDFFX1_HVT mem_reg_10__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[1] ) ) ;
SDFFX1_HVT mem_reg_10__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_1 ) , .Q ( mem_10_[0] ) ) ;
SDFFX1_HVT mem_reg_11__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[15] ) ) ;
SDFFX1_HVT mem_reg_11__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[14] ) ) ;
SDFFX1_HVT mem_reg_11__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[13] ) ) ;
SDFFX1_HVT mem_reg_11__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[12] ) ) ;
SDFFX1_HVT mem_reg_11__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[11] ) ) ;
SDFFX1_HVT mem_reg_11__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[10] ) ) ;
SDFFX1_HVT mem_reg_11__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[9] ) ) ;
SDFFX1_HVT mem_reg_11__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[8] ) ) ;
SDFFX1_HVT mem_reg_11__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[7] ) ) ;
SDFFX1_HVT mem_reg_11__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[6] ) ) ;
SDFFX1_HVT mem_reg_11__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[5] ) ) ;
SDFFX1_HVT mem_reg_11__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[4] ) ) ;
SDFFX1_HVT mem_reg_11__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[3] ) ) ;
SDFFX1_HVT mem_reg_11__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[2] ) ) ;
SDFFX1_HVT mem_reg_11__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[1] ) ) ;
SDFFX1_HVT mem_reg_11__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_2 ) , .Q ( mem_11_[0] ) ) ;
SDFFX1_HVT mem_reg_12__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[15] ) ) ;
SDFFX1_HVT mem_reg_12__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[14] ) ) ;
SDFFX1_HVT mem_reg_12__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[13] ) ) ;
SDFFX1_HVT mem_reg_12__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[12] ) ) ;
SDFFX1_HVT mem_reg_12__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[11] ) ) ;
SDFFX1_HVT mem_reg_12__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[10] ) ) ;
SDFFX1_HVT mem_reg_12__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[9] ) ) ;
SDFFX1_HVT mem_reg_12__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[8] ) ) ;
SDFFX1_HVT mem_reg_12__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[7] ) ) ;
SDFFX1_HVT mem_reg_12__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[6] ) ) ;
SDFFX1_HVT mem_reg_12__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[5] ) ) ;
SDFFX1_HVT mem_reg_12__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[4] ) ) ;
SDFFX1_HVT mem_reg_12__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[3] ) ) ;
SDFFX1_HVT mem_reg_12__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[2] ) ) ;
SDFFX1_HVT mem_reg_12__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[1] ) ) ;
SDFFX1_HVT mem_reg_12__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_3 ) , .Q ( mem_12_[0] ) ) ;
SDFFX1_HVT mem_reg_13__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[15] ) ) ;
SDFFX1_HVT mem_reg_13__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[14] ) ) ;
SDFFX1_HVT mem_reg_13__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[13] ) ) ;
SDFFX1_HVT mem_reg_13__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[12] ) ) ;
SDFFX1_HVT mem_reg_13__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[11] ) ) ;
SDFFX1_HVT mem_reg_13__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[10] ) ) ;
SDFFX1_HVT mem_reg_13__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[9] ) ) ;
SDFFX1_HVT mem_reg_13__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[8] ) ) ;
SDFFX1_HVT mem_reg_13__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[7] ) ) ;
SDFFX1_HVT mem_reg_13__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[6] ) ) ;
SDFFX1_HVT mem_reg_13__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[5] ) ) ;
SDFFX1_HVT mem_reg_13__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[4] ) ) ;
SDFFX1_HVT mem_reg_13__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[3] ) ) ;
SDFFX1_HVT mem_reg_13__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[2] ) ) ;
SDFFX1_HVT mem_reg_13__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[1] ) ) ;
SDFFX1_HVT mem_reg_13__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_4 ) , .Q ( mem_13_[0] ) ) ;
SDFFX1_HVT mem_reg_14__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[15] ) ) ;
SDFFX1_HVT mem_reg_14__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[14] ) ) ;
SDFFX1_HVT mem_reg_14__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[13] ) ) ;
SDFFX1_HVT mem_reg_14__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[12] ) ) ;
SDFFX1_HVT mem_reg_14__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[11] ) ) ;
SDFFX1_HVT mem_reg_14__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[10] ) ) ;
SDFFX1_HVT mem_reg_14__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[9] ) ) ;
SDFFX1_HVT mem_reg_14__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[8] ) ) ;
SDFFX1_HVT mem_reg_14__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[7] ) ) ;
SDFFX1_HVT mem_reg_14__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[6] ) ) ;
SDFFX1_HVT mem_reg_14__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[5] ) ) ;
SDFFX1_HVT mem_reg_14__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[4] ) ) ;
SDFFX1_HVT mem_reg_14__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[3] ) ) ;
SDFFX1_HVT mem_reg_14__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[2] ) ) ;
SDFFX1_HVT mem_reg_14__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[1] ) ) ;
SDFFX1_HVT mem_reg_14__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_5 ) , .Q ( mem_14_[0] ) ) ;
SDFFX1_HVT mem_reg_15__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[15] ) ) ;
SDFFX1_HVT mem_reg_15__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[14] ) ) ;
SDFFX1_HVT mem_reg_15__13_ ( .D ( din[13] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[13] ) ) ;
SDFFX1_HVT mem_reg_15__12_ ( .D ( din[12] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[12] ) ) ;
SDFFX1_HVT mem_reg_15__11_ ( .D ( din[11] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[11] ) ) ;
SDFFX1_HVT mem_reg_15__10_ ( .D ( din[10] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[10] ) ) ;
SDFFX1_HVT mem_reg_15__9_ ( .D ( din[9] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[9] ) ) ;
SDFFX1_HVT mem_reg_15__8_ ( .D ( din[8] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[8] ) ) ;
SDFFX1_HVT mem_reg_15__7_ ( .D ( din[7] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[7] ) ) ;
SDFFX1_HVT mem_reg_15__6_ ( .D ( din[6] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[6] ) ) ;
SDFFX1_HVT mem_reg_15__5_ ( .D ( din[5] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[5] ) ) ;
SDFFX1_HVT mem_reg_15__4_ ( .D ( din[4] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[4] ) ) ;
SDFFX1_HVT mem_reg_15__3_ ( .D ( din[3] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[3] ) ) ;
SDFFX1_HVT mem_reg_15__2_ ( .D ( din[2] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[2] ) ) ;
SDFFX1_HVT mem_reg_15__1_ ( .D ( din[1] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[1] ) ) ;
SDFFX1_HVT mem_reg_15__0_ ( .D ( din[0] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg_6 ) , .Q ( mem_15_[0] ) ) ;
NAND2X0_HVT ctmi_1537 ( .A1 ( count[4] ) , .A2 ( ctmn_1220 ) , 
    .Y ( ctmn_1223 ) ) ;
SDFFARX1_HVT wr_ptr_reg_1_ ( .D ( N26 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_wr_ptr_reg_clock_gate_wr_ptr_reg_18 ) , 
    .RSTB ( rst_n ) , .Q ( wr_ptr[1] ) , .QN ( ctmn_1268 ) ) ;
SDFFARX1_HVT wr_ptr_reg_0_ ( .D ( N27 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_wr_ptr_reg ) , .RSTB ( rst_n ) , .Q ( wr_ptr[0] ) , 
    .QN ( N27 ) ) ;
SDFFARX1_HVT rd_ptr_reg_3_ ( .D ( N29 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_rd_ptr_reg_clock_gate_rd_ptr_reg_17 ) , 
    .RSTB ( HFSNET_2 ) , .Q ( rd_ptr[3] ) , .QN ( ctmn_1226 ) ) ;
SDFFARX1_HVT rd_ptr_reg_2_ ( .D ( N30 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_rd_ptr_reg_clock_gate_rd_ptr_reg_17 ) , 
    .RSTB ( HFSNET_2 ) , .Q ( rd_ptr[2] ) , .QN ( ctmn_1227 ) ) ;
SDFFARX1_HVT rd_ptr_reg_1_ ( .D ( N31 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_rd_ptr_reg_clock_gate_rd_ptr_reg_17 ) , 
    .RSTB ( HFSNET_2 ) , .Q ( rd_ptr[1] ) , .QN ( ctmn_1233 ) ) ;
SDFFARX1_HVT rd_ptr_reg_0_ ( .D ( N32 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_rd_ptr_reg ) , .RSTB ( HFSNET_2 ) , 
    .Q ( rd_ptr[0] ) , .QN ( N32 ) ) ;
SDFFARX1_HVT count_reg_4_ ( .D ( clkgt_nextstate_net_9 ) , .SI ( 1'b0 ) , 
    .SE ( 1'b0 ) , .CLK ( clk_clock_gate_count_reg ) , .RSTB ( rst_n ) , 
    .Q ( count[4] ) , .QN ( ctmn_1221 ) ) ;
SDFFARX1_HVT count_reg_3_ ( .D ( clkgt_nextstate_net_7 ) , .SI ( 1'b0 ) , 
    .SE ( 1'b0 ) , .CLK ( clk_clock_gate_count_reg_clock_gate_count_reg_16 ) , 
    .RSTB ( rst_n ) , .Q ( count[3] ) ) ;
SDFFARX1_HVT count_reg_2_ ( .D ( clkgt_nextstate_net_5 ) , .SI ( 1'b0 ) , 
    .SE ( 1'b0 ) , .CLK ( clk_clock_gate_count_reg_clock_gate_count_reg_16 ) , 
    .RSTB ( rst_n ) , .Q ( count[2] ) ) ;
SDFFARX1_HVT count_reg_1_ ( .D ( clkgt_nextstate_net_3 ) , .SI ( 1'b0 ) , 
    .SE ( 1'b0 ) , .CLK ( clk_clock_gate_count_reg_clock_gate_count_reg_16 ) , 
    .RSTB ( rst_n ) , .Q ( count[1] ) ) ;
SDFFARX1_HVT count_reg_0_ ( .D ( clkgt_nextstate_net_0 ) , .SI ( 1'b0 ) , 
    .SE ( 1'b0 ) , .CLK ( clk_clock_gate_count_reg_clock_gate_count_reg_16 ) , 
    .RSTB ( rst_n ) , .Q ( count[0] ) , .QN ( clkgt_nextstate_net_0 ) ) ;
SDFFARX1_HVT wr_ptr_reg_3_ ( .D ( N24 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_wr_ptr_reg_clock_gate_wr_ptr_reg_18 ) , 
    .RSTB ( rst_n ) , .Q ( wr_ptr[3] ) , .QN ( ctmn_1275 ) ) ;
SDFFARX1_HVT wr_ptr_reg_2_ ( .D ( N25 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_wr_ptr_reg_clock_gate_wr_ptr_reg_18 ) , 
    .RSTB ( rst_n ) , .Q ( wr_ptr[2] ) , .QN ( ctmn_1273 ) ) ;
AND2X2_HVT ctmi_1539 ( .A1 ( ctmn_1223 ) , .A2 ( wr_en ) , .Y ( N23 ) ) ;
NAND2X0_RVT ctmi_1540 ( .A1 ( rd_en ) , .A2 ( empty ) , .Y ( ctmn_1224 ) ) ;
OR2X1_HVT ctmi_1542 ( .A1 ( N23 ) , .A2 ( N28 ) , .Y ( clkgt_enable_net_0 ) ) ;
CGLPPRX2_HVT clock_gate_rd_ptr_reg_17 ( .SE ( 1'b0 ) , 
    .EN ( clkgt_enable_net_1 ) , .CLK ( clk_clock_gate_rd_ptr_reg ) , 
    .GCLK ( clk_clock_gate_rd_ptr_reg_clock_gate_rd_ptr_reg_17 ) ) ;
NAND2X0_HVT ctmi_1544 ( .A1 ( N23 ) , .A2 ( N28 ) , .Y ( ctmn_1225 ) ) ;
AND3X1_HVT ctmi_350 ( .A1 ( count[1] ) , .A2 ( count[0] ) , 
    .A3 ( ctmn_1224 ) , .Y ( ctmn_1389 ) ) ;
CGLPPRX2_HVT clock_gate_count_reg_16 ( .SE ( 1'b0 ) , .EN ( ctmn_1225 ) , 
    .CLK ( clk_clock_gate_count_reg ) , 
    .GCLK ( clk_clock_gate_count_reg_clock_gate_count_reg_16 ) ) ;
NAND2X0_HVT ctmi_1748 ( .A1 ( ctmn_1265 ) , .A2 ( ctmn_1269 ) , .Y ( N26 ) ) ;
OA21X1_HVT ctmi_1742 ( .A1 ( wr_ptr[2] ) , .A2 ( ctmn_1272 ) , 
    .A3 ( ctmn_1263 ) , .Y ( N25 ) ) ;
AO21X1_HVT ctmi_1743 ( .A1 ( ctmn_1387 ) , .A2 ( phfnn_472 ) , 
    .A3 ( phfnn_473 ) , .Y ( clkgt_nextstate_net_3 ) ) ;
INVX0_HVT phfnr_buf_980 ( .A ( ctmn_1278 ) , .Y ( phfnn_473 ) ) ;
AO22X1_HVT ctmi_1750 ( .A1 ( ctmn_1275 ) , .A2 ( phfnn_466 ) , 
    .A3 ( wr_ptr[3] ) , .A4 ( ctmn_1263 ) , .Y ( N24 ) ) ;
AO22X1_HVT ctmi_1749 ( .A1 ( ctmn_1227 ) , .A2 ( phfnn_468 ) , 
    .A3 ( rd_ptr[2] ) , .A4 ( ctmn_1237 ) , .Y ( N30 ) ) ;
AND4X1_HVT ctmi_1585 ( .A1 ( N23 ) , .A2 ( rst_n ) , .A3 ( wr_ptr[3] ) , 
    .A4 ( phfnn_466 ) , .Y ( N21 ) ) ;
AO21X1_HVT ctmi_1747 ( .A1 ( rd_ptr[3] ) , .A2 ( HFSNET_0 ) , 
    .A3 ( ctmn_1258 ) , .Y ( N29 ) ) ;
OA222X1_HVT ctmi_1744 ( .A1 ( count[1] ) , .A2 ( count[0] ) , 
    .A3 ( count[1] ) , .A4 ( ctmn_1224 ) , .A5 ( count[0] ) , .A6 ( wr_en ) , 
    .Y ( ctmn_1387 ) ) ;
INVX0_HVT phfnr_buf_973 ( .A ( ctmn_1263 ) , .Y ( phfnn_466 ) ) ;
NAND3X0_HVT ctmi_1586 ( .A1 ( wr_ptr[0] ) , .A2 ( wr_ptr[1] ) , 
    .A3 ( wr_ptr[2] ) , .Y ( ctmn_1263 ) ) ;
NAND2X0_HVT ctmi_1746 ( .A1 ( ctmn_1234 ) , .A2 ( ctmn_1229 ) , .Y ( N31 ) ) ;
OAI22X1_HVT ctmi_1751 ( .A1 ( count[4] ) , .A2 ( ctmn_1390 ) , 
    .A3 ( ctmn_1391 ) , .A4 ( ctmn_1220 ) , .Y ( clkgt_nextstate_net_9 ) ) ;
INVX0_HVT phfnr_buf_972 ( .A ( ctmn_1265 ) , .Y ( phfnn_465 ) ) ;
NAND3X0_HVT ctmi_1752 ( .A1 ( count[3] ) , .A2 ( count[2] ) , 
    .A3 ( ctmn_1389 ) , .Y ( ctmn_1390 ) ) ;
INVX0_HVT phfnr_buf_974 ( .A ( ctmn_1229 ) , .Y ( phfnn_467 ) ) ;
NAND2X0_HVT ctmi_1754 ( .A1 ( count[4] ) , .A2 ( ctmn_1390 ) , 
    .Y ( ctmn_1391 ) ) ;
AND2X1_HVT ctmi_1588 ( .A1 ( phfnn_465 ) , .A2 ( ctmn_1267 ) , .Y ( N18 ) ) ;
NAND2X0_HVT ctmi_1589 ( .A1 ( wr_ptr[1] ) , .A2 ( N27 ) , .Y ( ctmn_1265 ) ) ;
INVX0_HVT phfnr_buf_975 ( .A ( ctmn_1237 ) , .Y ( phfnn_468 ) ) ;
AND4X1_HVT ctmi_1591 ( .A1 ( N23 ) , .A2 ( wr_ptr[2] ) , .A3 ( rst_n ) , 
    .A4 ( wr_ptr[3] ) , .Y ( ctmn_1267 ) ) ;
AND2X1_HVT ctmi_1592 ( .A1 ( ctmn_1267 ) , .A2 ( phfnn_469 ) , .Y ( N17 ) ) ;
NAND2X0_HVT ctmi_1593 ( .A1 ( wr_ptr[0] ) , .A2 ( ctmn_1268 ) , 
    .Y ( ctmn_1269 ) ) ;
INVX0_HVT phfnr_buf_976 ( .A ( ctmn_1269 ) , .Y ( phfnn_469 ) ) ;
INVX0_HVT phfnr_buf_977 ( .A ( ctmn_1234 ) , .Y ( phfnn_470 ) ) ;
AND2X1_HVT ctmi_1596 ( .A1 ( ctmn_1267 ) , .A2 ( ctmn_1271 ) , .Y ( N16 ) ) ;
AND2X1_HVT ctmi_1597 ( .A1 ( N27 ) , .A2 ( ctmn_1268 ) , .Y ( ctmn_1271 ) ) ;
AND2X1_HVT ctmi_1598 ( .A1 ( ctmn_1272 ) , .A2 ( ctmn_1274 ) , .Y ( N14 ) ) ;
AND2X1_HVT ctmi_1599 ( .A1 ( wr_ptr[0] ) , .A2 ( wr_ptr[1] ) , 
    .Y ( ctmn_1272 ) ) ;
AND4X1_HVT ctmi_1600 ( .A1 ( ctmn_1273 ) , .A2 ( N23 ) , .A3 ( rst_n ) , 
    .A4 ( wr_ptr[3] ) , .Y ( ctmn_1274 ) ) ;
XOR2X1_HVT ctmi_1616 ( .A1 ( ctmn_1280 ) , .A2 ( count[2] ) , 
    .Y ( clkgt_nextstate_net_5 ) ) ;
AND2X1_HVT ctmi_1605 ( .A1 ( ctmn_1272 ) , .A2 ( ctmn_1276 ) , .Y ( N10 ) ) ;
INVX0_HVT HFSINV_508_1041 ( .A ( ctmn_1246 ) , .Y ( HFSNET_0 ) ) ;
AND2X1_HVT ctmi_1602 ( .A1 ( phfnn_465 ) , .A2 ( ctmn_1274 ) , .Y ( N13 ) ) ;
AND2X1_HVT ctmi_1603 ( .A1 ( phfnn_469 ) , .A2 ( ctmn_1274 ) , .Y ( N12 ) ) ;
AND2X1_HVT ctmi_1604 ( .A1 ( ctmn_1271 ) , .A2 ( ctmn_1274 ) , .Y ( N11 ) ) ;
NAND2X0_HVT ctmi_1617 ( .A1 ( ctmn_1278 ) , .A2 ( phfnn_472 ) , 
    .Y ( ctmn_1280 ) ) ;
AND4X1_HVT ctmi_1606 ( .A1 ( ctmn_1275 ) , .A2 ( N23 ) , .A3 ( wr_ptr[2] ) , 
    .A4 ( rst_n ) , .Y ( ctmn_1276 ) ) ;
INVX0_HVT ctmi_28 ( .A ( ctmn_1224 ) , .Y ( N28 ) ) ;
AND2X1_HVT ctmi_1608 ( .A1 ( phfnn_465 ) , .A2 ( ctmn_1276 ) , .Y ( N9 ) ) ;
AND2X1_HVT ctmi_1609 ( .A1 ( phfnn_469 ) , .A2 ( ctmn_1276 ) , .Y ( N7 ) ) ;
AND2X1_HVT ctmi_1610 ( .A1 ( ctmn_1271 ) , .A2 ( ctmn_1276 ) , .Y ( N6 ) ) ;
AND2X1_HVT ctmi_1611 ( .A1 ( ctmn_1272 ) , .A2 ( ctmn_1277 ) , .Y ( N5 ) ) ;
AND4X1_HVT ctmi_1612 ( .A1 ( ctmn_1275 ) , .A2 ( ctmn_1273 ) , .A3 ( N23 ) , 
    .A4 ( rst_n ) , .Y ( ctmn_1277 ) ) ;
AND2X1_HVT ctmi_1613 ( .A1 ( phfnn_465 ) , .A2 ( ctmn_1277 ) , .Y ( N4 ) ) ;
AND2X1_HVT ctmi_1614 ( .A1 ( phfnn_469 ) , .A2 ( ctmn_1277 ) , .Y ( N3 ) ) ;
AND2X1_HVT ctmi_1615 ( .A1 ( ctmn_1271 ) , .A2 ( ctmn_1277 ) , .Y ( N2 ) ) ;
OR3X1_HVT ctmi_1618 ( .A1 ( count[1] ) , .A2 ( count[0] ) , .A3 ( N23 ) , 
    .Y ( ctmn_1278 ) ) ;
AO221X1_HVT ctmi_586 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[15] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[15] ) , .A5 ( ctmn_256 ) , 
    .Y ( dout[15] ) ) ;
XNOR2X1_HVT ctmi_1620 ( .A1 ( count[3] ) , .A2 ( ctmn_1281 ) , 
    .Y ( clkgt_nextstate_net_7 ) ) ;
MUX21X1_HVT ctmi_1621 ( .A1 ( ctmn_1278 ) , .A2 ( phfnn_472 ) , 
    .S0 ( count[2] ) , .Y ( ctmn_1281 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg ( .SE ( 1'b0 ) , .EN ( N2 ) , .CLK ( clk ) , 
    .GCLK ( clk_clock_gate_mem_reg ) ) ;
AO221X1_HVT ctmi_616 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[0] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[0] ) , .A5 ( ctmn_271 ) , 
    .Y ( dout[0] ) ) ;
AO222X1_HVT ctmi_1623 ( .A1 ( ctmn_1231 ) , .A2 ( mem_2_[1] ) , 
    .A3 ( ctmn_1236 ) , .A4 ( mem_5_[1] ) , .A5 ( ctmn_1240 ) , 
    .A6 ( mem_11_[1] ) , .Y ( ctmn_1282 ) ) ;
OR3X1_HVT ctmi_617 ( .A1 ( ctmn_1256_CDR1 ) , .A2 ( ctmn_1261_CDR1 ) , 
    .A3 ( ctmn_1241_CDR1 ) , .Y ( ctmn_271 ) ) ;
AO221X1_HVT ctmi_1625 ( .A1 ( ctmn_1244 ) , .A2 ( mem_12_[1] ) , 
    .A3 ( ctmn_1245 ) , .A4 ( mem_3_[1] ) , .A5 ( ctmn_1285_CDR1 ) , 
    .Y ( ctmn_1286_CDR1 ) ) ;
AO221X1_HVT ctmi_1626 ( .A1 ( ctmn_1248 ) , .A2 ( mem_1_[1] ) , 
    .A3 ( ctmn_1246 ) , .A4 ( mem_15_[1] ) , .A5 ( ctmn_1284_CDR1 ) , 
    .Y ( ctmn_1285_CDR1 ) ) ;
AO221X1_HVT ctmi_1627 ( .A1 ( mem_6_[1] ) , .A2 ( ctmn_1249 ) , 
    .A3 ( mem_8_[1] ) , .A4 ( ctmn_1250 ) , .A5 ( ctmn_1283_CDR1 ) , 
    .Y ( ctmn_1284_CDR1 ) ) ;
AO221X1_HVT ctmi_614 ( .A1 ( ctmn_1242 ) , .A2 ( mem_14_[1] ) , 
    .A3 ( ctmn_1257 ) , .A4 ( mem_4_[1] ) , .A5 ( ctmn_270_CDR1 ) , 
    .Y ( dout[1] ) ) ;
AO222X1_HVT ctmi_1631 ( .A1 ( ctmn_1231 ) , .A2 ( mem_2_[2] ) , 
    .A3 ( ctmn_1236 ) , .A4 ( mem_5_[2] ) , .A5 ( ctmn_1240 ) , 
    .A6 ( mem_11_[2] ) , .Y ( ctmn_1289 ) ) ;
OR3X1_HVT ctmi_615 ( .A1 ( ctmn_1286_CDR1 ) , .A2 ( ctmn_1287 ) , 
    .A3 ( ctmn_1282 ) , .Y ( ctmn_270_CDR1 ) ) ;
AO221X1_HVT ctmi_1633 ( .A1 ( ctmn_1245 ) , .A2 ( mem_3_[2] ) , 
    .A3 ( ctmn_1244 ) , .A4 ( mem_12_[2] ) , .A5 ( ctmn_1292_CDR1 ) , 
    .Y ( ctmn_1293_CDR1 ) ) ;
AO221X1_HVT ctmi_1634 ( .A1 ( ctmn_1246 ) , .A2 ( mem_15_[2] ) , 
    .A3 ( ctmn_1248 ) , .A4 ( mem_1_[2] ) , .A5 ( ctmn_1291_CDR1 ) , 
    .Y ( ctmn_1292_CDR1 ) ) ;
AO221X1_HVT ctmi_1635 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[2] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[2] ) , .A5 ( ctmn_1290_CDR1 ) , 
    .Y ( ctmn_1291_CDR1 ) ) ;
AO22X1_HVT ctmi_1636 ( .A1 ( ctmn_1252 ) , .A2 ( mem_13_[2] ) , 
    .A3 ( ctmn_1251 ) , .A4 ( mem_10_[2] ) , .Y ( ctmn_1290_CDR1 ) ) ;
AO222X1_HVT ctmi_1637 ( .A1 ( ctmn_1258 ) , .A2 ( mem_7_[2] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[2] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[2] ) , .Y ( ctmn_1294_CDR1 ) ) ;
AO221X1_HVT ctmi_612 ( .A1 ( ctmn_1242 ) , .A2 ( mem_14_[2] ) , 
    .A3 ( ctmn_1257 ) , .A4 ( mem_4_[2] ) , .A5 ( ctmn_269_CDR1 ) , 
    .Y ( dout[2] ) ) ;
AO222X1_HVT ctmi_1639 ( .A1 ( ctmn_1231 ) , .A2 ( mem_2_[3] ) , 
    .A3 ( ctmn_1240 ) , .A4 ( mem_11_[3] ) , .A5 ( ctmn_1236 ) , 
    .A6 ( mem_5_[3] ) , .Y ( ctmn_1296_CDR1 ) ) ;
OR3X1_HVT ctmi_613 ( .A1 ( ctmn_1293_CDR1 ) , .A2 ( ctmn_1294_CDR1 ) , 
    .A3 ( ctmn_1289 ) , .Y ( ctmn_269_CDR1 ) ) ;
AO221X1_HVT ctmi_1641 ( .A1 ( ctmn_1245 ) , .A2 ( mem_3_[3] ) , 
    .A3 ( ctmn_1244 ) , .A4 ( mem_12_[3] ) , .A5 ( ctmn_1299_CDR1 ) , 
    .Y ( ctmn_1300 ) ) ;
AO221X1_HVT ctmi_1642 ( .A1 ( ctmn_1248 ) , .A2 ( mem_1_[3] ) , 
    .A3 ( ctmn_1246 ) , .A4 ( mem_15_[3] ) , .A5 ( ctmn_1298 ) , 
    .Y ( ctmn_1299_CDR1 ) ) ;
AO221X1_HVT ctmi_1643 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[3] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[3] ) , .A5 ( ctmn_1297 ) , 
    .Y ( ctmn_1298 ) ) ;
AO22X1_HVT ctmi_1644 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[3] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[3] ) , .Y ( ctmn_1297 ) ) ;
AO222X1_HVT ctmi_1645 ( .A1 ( ctmn_1258 ) , .A2 ( mem_7_[3] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[3] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[3] ) , .Y ( ctmn_1301 ) ) ;
AO221X1_HVT ctmi_610 ( .A1 ( ctmn_1242 ) , .A2 ( mem_14_[3] ) , 
    .A3 ( ctmn_1257 ) , .A4 ( mem_4_[3] ) , .A5 ( ctmn_268_CDR1 ) , 
    .Y ( dout[3] ) ) ;
AO222X1_HVT ctmi_1647 ( .A1 ( ctmn_1236 ) , .A2 ( mem_5_[4] ) , 
    .A3 ( ctmn_1240 ) , .A4 ( mem_11_[4] ) , .A5 ( ctmn_1231 ) , 
    .A6 ( mem_2_[4] ) , .Y ( ctmn_1303 ) ) ;
OR3X1_HVT ctmi_611 ( .A1 ( ctmn_1300 ) , .A2 ( ctmn_1301 ) , 
    .A3 ( ctmn_1296_CDR1 ) , .Y ( ctmn_268_CDR1 ) ) ;
AO221X1_HVT ctmi_1649 ( .A1 ( ctmn_1244 ) , .A2 ( mem_12_[4] ) , 
    .A3 ( ctmn_1245 ) , .A4 ( mem_3_[4] ) , .A5 ( ctmn_1306 ) , 
    .Y ( ctmn_1307 ) ) ;
AO221X1_HVT ctmi_1650 ( .A1 ( ctmn_1246 ) , .A2 ( mem_15_[4] ) , 
    .A3 ( ctmn_1248 ) , .A4 ( mem_1_[4] ) , .A5 ( ctmn_1305 ) , 
    .Y ( ctmn_1306 ) ) ;
AO221X1_HVT ctmi_1651 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[4] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[4] ) , .A5 ( ctmn_1304 ) , 
    .Y ( ctmn_1305 ) ) ;
AO22X1_HVT ctmi_1652 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[4] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[4] ) , .Y ( ctmn_1304 ) ) ;
AO222X1_HVT ctmi_1653 ( .A1 ( ctmn_1258 ) , .A2 ( mem_7_[4] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[4] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[4] ) , .Y ( ctmn_1308 ) ) ;
AO221X1_HVT ctmi_608 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[4] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[4] ) , .A5 ( ctmn_267 ) , 
    .Y ( dout[4] ) ) ;
AO222X1_HVT ctmi_1655 ( .A1 ( ctmn_1231 ) , .A2 ( mem_2_[5] ) , 
    .A3 ( ctmn_1236 ) , .A4 ( mem_5_[5] ) , .A5 ( ctmn_1240 ) , 
    .A6 ( mem_11_[5] ) , .Y ( ctmn_1310 ) ) ;
CGLPPRX2_HVT clock_gate_count_reg ( .SE ( 1'b0 ) , 
    .EN ( clkgt_enable_net_0 ) , .CLK ( clk ) , 
    .GCLK ( clk_clock_gate_count_reg ) ) ;
OR3X1_HVT ctmi_609 ( .A1 ( ctmn_1307 ) , .A2 ( ctmn_1308 ) , 
    .A3 ( ctmn_1303 ) , .Y ( ctmn_267 ) ) ;
AO221X1_HVT ctmi_1657 ( .A1 ( ctmn_1244 ) , .A2 ( mem_12_[5] ) , 
    .A3 ( ctmn_1245 ) , .A4 ( mem_3_[5] ) , .A5 ( ctmn_1313 ) , 
    .Y ( ctmn_1314 ) ) ;
AO221X1_HVT ctmi_1658 ( .A1 ( ctmn_1246 ) , .A2 ( mem_15_[5] ) , 
    .A3 ( ctmn_1248 ) , .A4 ( mem_1_[5] ) , .A5 ( ctmn_1312 ) , 
    .Y ( ctmn_1313 ) ) ;
AO221X1_HVT ctmi_1659 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[5] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[5] ) , .A5 ( ctmn_1311 ) , 
    .Y ( ctmn_1312 ) ) ;
AO22X1_HVT ctmi_1660 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[5] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[5] ) , .Y ( ctmn_1311 ) ) ;
AO222X1_HVT ctmi_1661 ( .A1 ( ctmn_1258 ) , .A2 ( mem_7_[5] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[5] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[5] ) , .Y ( ctmn_1315 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_1 ( .SE ( 1'b0 ) , .EN ( N13 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_1 ) ) ;
AO221X1_HVT ctmi_606 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[5] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[5] ) , .A5 ( ctmn_266 ) , 
    .Y ( dout[5] ) ) ;
AO222X1_HVT ctmi_1663 ( .A1 ( ctmn_1240 ) , .A2 ( mem_11_[6] ) , 
    .A3 ( ctmn_1236 ) , .A4 ( mem_5_[6] ) , .A5 ( ctmn_1231 ) , 
    .A6 ( mem_2_[6] ) , .Y ( ctmn_1317_CDR1 ) ) ;
OR3X1_HVT ctmi_607 ( .A1 ( ctmn_1314 ) , .A2 ( ctmn_1315 ) , 
    .A3 ( ctmn_1310 ) , .Y ( ctmn_266 ) ) ;
AO221X1_HVT ctmi_1665 ( .A1 ( ctmn_1245 ) , .A2 ( mem_3_[6] ) , 
    .A3 ( ctmn_1244 ) , .A4 ( mem_12_[6] ) , .A5 ( ctmn_1320 ) , 
    .Y ( ctmn_1321_CDR1 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_7 ( .SE ( 1'b0 ) , .EN ( N3 ) , .CLK ( clk ) , 
    .GCLK ( clk_clock_gate_mem_reg_7 ) ) ;
AO221X1_HVT ctmi_1666 ( .A1 ( ctmn_1246 ) , .A2 ( mem_15_[6] ) , 
    .A3 ( ctmn_1248 ) , .A4 ( mem_1_[6] ) , .A5 ( ctmn_1319 ) , 
    .Y ( ctmn_1320 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_8 ( .SE ( 1'b0 ) , .EN ( N4 ) , .CLK ( clk ) , 
    .GCLK ( clk_clock_gate_mem_reg_8 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_4 ( .SE ( 1'b0 ) , .EN ( N17 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_4 ) ) ;
AO221X1_HVT ctmi_1667 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[6] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[6] ) , .A5 ( ctmn_1318 ) , 
    .Y ( ctmn_1319 ) ) ;
AO22X1_HVT ctmi_1668 ( .A1 ( ctmn_1252 ) , .A2 ( mem_13_[6] ) , 
    .A3 ( ctmn_1251 ) , .A4 ( mem_10_[6] ) , .Y ( ctmn_1318 ) ) ;
AO222X1_HVT ctmi_1669 ( .A1 ( ctmn_1260 ) , .A2 ( mem_0_[6] ) , 
    .A3 ( ctmn_1258 ) , .A4 ( mem_7_[6] ) , .A5 ( ctmn_1259 ) , 
    .A6 ( mem_9_[6] ) , .Y ( ctmn_1322_CDR1 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_13 ( .SE ( 1'b0 ) , .EN ( N10 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_13 ) ) ;
AO221X1_HVT ctmi_604 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[6] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[6] ) , .A5 ( ctmn_265_CDR1 ) , 
    .Y ( dout[6] ) ) ;
AO222X1_HVT ctmi_1671 ( .A1 ( ctmn_1236 ) , .A2 ( mem_5_[7] ) , 
    .A3 ( ctmn_1231 ) , .A4 ( mem_2_[7] ) , .A5 ( ctmn_1240 ) , 
    .A6 ( mem_11_[7] ) , .Y ( ctmn_1324_CDR1 ) ) ;
OR3X1_HVT ctmi_605 ( .A1 ( ctmn_1321_CDR1 ) , .A2 ( ctmn_1322_CDR1 ) , 
    .A3 ( ctmn_1317_CDR1 ) , .Y ( ctmn_265_CDR1 ) ) ;
AO221X1_HVT ctmi_1673 ( .A1 ( ctmn_1244 ) , .A2 ( mem_12_[7] ) , 
    .A3 ( ctmn_1245 ) , .A4 ( mem_3_[7] ) , .A5 ( ctmn_1327_CDR1 ) , 
    .Y ( ctmn_1328_CDR1 ) ) ;
AO221X1_HVT ctmi_1674 ( .A1 ( ctmn_1248 ) , .A2 ( mem_1_[7] ) , 
    .A3 ( ctmn_1246 ) , .A4 ( mem_15_[7] ) , .A5 ( ctmn_1326 ) , 
    .Y ( ctmn_1327_CDR1 ) ) ;
AO221X1_HVT ctmi_1675 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[7] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[7] ) , .A5 ( ctmn_1325 ) , 
    .Y ( ctmn_1326 ) ) ;
AO22X1_HVT ctmi_1676 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[7] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[7] ) , .Y ( ctmn_1325 ) ) ;
AO222X1_HVT ctmi_1677 ( .A1 ( ctmn_1258 ) , .A2 ( mem_7_[7] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[7] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[7] ) , .Y ( ctmn_1329 ) ) ;
AO221X1_HVT ctmi_602 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[7] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[7] ) , .A5 ( ctmn_264 ) , 
    .Y ( dout[7] ) ) ;
AO222X1_HVT ctmi_1679 ( .A1 ( ctmn_1231 ) , .A2 ( mem_2_[8] ) , 
    .A3 ( ctmn_1236 ) , .A4 ( mem_5_[8] ) , .A5 ( ctmn_1240 ) , 
    .A6 ( mem_11_[8] ) , .Y ( ctmn_1331 ) ) ;
OR3X1_HVT ctmi_603 ( .A1 ( ctmn_1328_CDR1 ) , .A2 ( ctmn_1329 ) , 
    .A3 ( ctmn_1324_CDR1 ) , .Y ( ctmn_264 ) ) ;
AO221X1_HVT ctmi_1681 ( .A1 ( ctmn_1244 ) , .A2 ( mem_12_[8] ) , 
    .A3 ( ctmn_1245 ) , .A4 ( mem_3_[8] ) , .A5 ( ctmn_1334 ) , 
    .Y ( ctmn_1335 ) ) ;
AO221X1_HVT ctmi_1682 ( .A1 ( ctmn_1246 ) , .A2 ( mem_15_[8] ) , 
    .A3 ( ctmn_1248 ) , .A4 ( mem_1_[8] ) , .A5 ( ctmn_1333 ) , 
    .Y ( ctmn_1334 ) ) ;
AO221X1_HVT ctmi_1683 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[8] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[8] ) , .A5 ( ctmn_1332 ) , 
    .Y ( ctmn_1333 ) ) ;
AO22X1_HVT ctmi_1684 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[8] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[8] ) , .Y ( ctmn_1332 ) ) ;
AO222X1_HVT ctmi_1685 ( .A1 ( ctmn_1258 ) , .A2 ( mem_7_[8] ) , 
    .A3 ( ctmn_1260 ) , .A4 ( mem_0_[8] ) , .A5 ( ctmn_1259 ) , 
    .A6 ( mem_9_[8] ) , .Y ( ctmn_1336_CDR1 ) ) ;
AO221X1_HVT ctmi_600 ( .A1 ( ctmn_1242 ) , .A2 ( mem_14_[8] ) , 
    .A3 ( ctmn_1257 ) , .A4 ( mem_4_[8] ) , .A5 ( ctmn_263_CDR1 ) , 
    .Y ( dout[8] ) ) ;
AO222X1_HVT ctmi_1687 ( .A1 ( ctmn_1231 ) , .A2 ( mem_2_[9] ) , 
    .A3 ( ctmn_1236 ) , .A4 ( mem_5_[9] ) , .A5 ( ctmn_1240 ) , 
    .A6 ( mem_11_[9] ) , .Y ( ctmn_1338 ) ) ;
OR3X1_HVT ctmi_601 ( .A1 ( ctmn_1335 ) , .A2 ( ctmn_1336_CDR1 ) , 
    .A3 ( ctmn_1331 ) , .Y ( ctmn_263_CDR1 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_2 ( .SE ( 1'b0 ) , .EN ( N14 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_2 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_3 ( .SE ( 1'b0 ) , .EN ( N16 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_3 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_5 ( .SE ( 1'b0 ) , .EN ( N18 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_5 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_6 ( .SE ( 1'b0 ) , .EN ( N21 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_6 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_9 ( .SE ( 1'b0 ) , .EN ( N5 ) , .CLK ( clk ) , 
    .GCLK ( clk_clock_gate_mem_reg_9 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_10 ( .SE ( 1'b0 ) , .EN ( N6 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_10 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_11 ( .SE ( 1'b0 ) , .EN ( N7 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_11 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_12 ( .SE ( 1'b0 ) , .EN ( N9 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_12 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_14 ( .SE ( 1'b0 ) , .EN ( N11 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_14 ) ) ;
CGLPPRX2_HVT clock_gate_mem_reg_15 ( .SE ( 1'b0 ) , .EN ( N12 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_mem_reg_15 ) ) ;
CGLPPRX2_HVT clock_gate_rd_ptr_reg ( .SE ( 1'b0 ) , .EN ( N28 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_rd_ptr_reg ) ) ;
CGLPPRX2_HVT clock_gate_wr_ptr_reg ( .SE ( 1'b0 ) , .EN ( N23 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_wr_ptr_reg ) ) ;
AO221X1_HVT ctmi_1689 ( .A1 ( ctmn_1244 ) , .A2 ( mem_12_[9] ) , 
    .A3 ( ctmn_1245 ) , .A4 ( mem_3_[9] ) , .A5 ( ctmn_1341_CDR1 ) , 
    .Y ( ctmn_1342_CDR1 ) ) ;
AO221X1_HVT ctmi_1690 ( .A1 ( ctmn_1248 ) , .A2 ( mem_1_[9] ) , 
    .A3 ( ctmn_1246 ) , .A4 ( mem_15_[9] ) , .A5 ( ctmn_1340_CDR1 ) , 
    .Y ( ctmn_1341_CDR1 ) ) ;
AO221X1_HVT ctmi_1691 ( .A1 ( ctmn_1250 ) , .A2 ( mem_8_[9] ) , 
    .A3 ( ctmn_1249 ) , .A4 ( mem_6_[9] ) , .A5 ( ctmn_1339_CDR1 ) , 
    .Y ( ctmn_1340_CDR1 ) ) ;
AO22X1_HVT ctmi_1692 ( .A1 ( ctmn_1252 ) , .A2 ( mem_13_[9] ) , 
    .A3 ( ctmn_1251 ) , .A4 ( mem_10_[9] ) , .Y ( ctmn_1339_CDR1 ) ) ;
AO222X1_HVT ctmi_1693 ( .A1 ( ctmn_1260 ) , .A2 ( mem_0_[9] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[9] ) , .A5 ( ctmn_1258 ) , 
    .A6 ( mem_7_[9] ) , .Y ( ctmn_1343_CDR1 ) ) ;
AO221X1_HVT ctmi_598 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[9] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[9] ) , .A5 ( ctmn_262 ) , 
    .Y ( dout[9] ) ) ;
AO222X1_HVT ctmi_1695 ( .A1 ( ctmn_1231 ) , .A2 ( mem_2_[10] ) , 
    .A3 ( ctmn_1236 ) , .A4 ( mem_5_[10] ) , .A5 ( ctmn_1240 ) , 
    .A6 ( mem_11_[10] ) , .Y ( ctmn_1345_CDR1 ) ) ;
OR3X1_HVT ctmi_599 ( .A1 ( ctmn_1342_CDR1 ) , .A2 ( ctmn_1343_CDR1 ) , 
    .A3 ( ctmn_1338 ) , .Y ( ctmn_262 ) ) ;
AO221X1_HVT ctmi_1697 ( .A1 ( ctmn_1244 ) , .A2 ( mem_12_[10] ) , 
    .A3 ( ctmn_1245 ) , .A4 ( mem_3_[10] ) , .A5 ( ctmn_1348_CDR1 ) , 
    .Y ( ctmn_1349_CDR1 ) ) ;
AO221X1_HVT ctmi_1698 ( .A1 ( ctmn_1248 ) , .A2 ( mem_1_[10] ) , 
    .A3 ( ctmn_1246 ) , .A4 ( mem_15_[10] ) , .A5 ( ctmn_1347_CDR1 ) , 
    .Y ( ctmn_1348_CDR1 ) ) ;
AO221X1_HVT ctmi_1699 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[10] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[10] ) , .A5 ( ctmn_1346_CDR1 ) , 
    .Y ( ctmn_1347_CDR1 ) ) ;
AO22X1_HVT ctmi_1700 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[10] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[10] ) , .Y ( ctmn_1346_CDR1 ) ) ;
AO222X1_HVT ctmi_1701 ( .A1 ( ctmn_1258 ) , .A2 ( mem_7_[10] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[10] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[10] ) , .Y ( ctmn_1350 ) ) ;
AO221X1_HVT ctmi_596 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[10] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[10] ) , .A5 ( ctmn_261 ) , 
    .Y ( dout[10] ) ) ;
AO222X1_HVT ctmi_1703 ( .A1 ( ctmn_1236 ) , .A2 ( mem_5_[11] ) , 
    .A3 ( ctmn_1231 ) , .A4 ( mem_2_[11] ) , .A5 ( ctmn_1240 ) , 
    .A6 ( mem_11_[11] ) , .Y ( ctmn_1352 ) ) ;
OR3X1_HVT ctmi_597 ( .A1 ( ctmn_1349_CDR1 ) , .A2 ( ctmn_1350 ) , 
    .A3 ( ctmn_1345_CDR1 ) , .Y ( ctmn_261 ) ) ;
AO221X1_HVT ctmi_1705 ( .A1 ( ctmn_1244 ) , .A2 ( mem_12_[11] ) , 
    .A3 ( ctmn_1245 ) , .A4 ( mem_3_[11] ) , .A5 ( ctmn_1355_CDR1 ) , 
    .Y ( ctmn_1356_CDR1 ) ) ;
AO221X1_HVT ctmi_1706 ( .A1 ( ctmn_1246 ) , .A2 ( mem_15_[11] ) , 
    .A3 ( ctmn_1248 ) , .A4 ( mem_1_[11] ) , .A5 ( ctmn_1354_CDR1 ) , 
    .Y ( ctmn_1355_CDR1 ) ) ;
AO221X1_HVT ctmi_1707 ( .A1 ( ctmn_1250 ) , .A2 ( mem_8_[11] ) , 
    .A3 ( ctmn_1249 ) , .A4 ( mem_6_[11] ) , .A5 ( ctmn_1353 ) , 
    .Y ( ctmn_1354_CDR1 ) ) ;
AO22X1_HVT ctmi_1708 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[11] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[11] ) , .Y ( ctmn_1353 ) ) ;
AO222X1_HVT ctmi_1709 ( .A1 ( ctmn_1260 ) , .A2 ( mem_0_[11] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[11] ) , .A5 ( ctmn_1258 ) , 
    .A6 ( mem_7_[11] ) , .Y ( ctmn_1357_CDR1 ) ) ;
AO221X1_HVT ctmi_594 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[11] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[11] ) , .A5 ( ctmn_260 ) , 
    .Y ( dout[11] ) ) ;
AO222X1_HVT ctmi_1711 ( .A1 ( ctmn_1236 ) , .A2 ( mem_5_[12] ) , 
    .A3 ( ctmn_1231 ) , .A4 ( mem_2_[12] ) , .A5 ( ctmn_1240 ) , 
    .A6 ( mem_11_[12] ) , .Y ( ctmn_1359_CDR1 ) ) ;
OR3X1_HVT ctmi_595 ( .A1 ( ctmn_1356_CDR1 ) , .A2 ( ctmn_1357_CDR1 ) , 
    .A3 ( ctmn_1352 ) , .Y ( ctmn_260 ) ) ;
AO221X1_HVT ctmi_1713 ( .A1 ( ctmn_1244 ) , .A2 ( mem_12_[12] ) , 
    .A3 ( ctmn_1245 ) , .A4 ( mem_3_[12] ) , .A5 ( ctmn_1362_CDR1 ) , 
    .Y ( ctmn_1363_CDR1 ) ) ;
AO221X1_HVT ctmi_1714 ( .A1 ( ctmn_1248 ) , .A2 ( mem_1_[12] ) , 
    .A3 ( ctmn_1246 ) , .A4 ( mem_15_[12] ) , .A5 ( ctmn_1361 ) , 
    .Y ( ctmn_1362_CDR1 ) ) ;
AO221X1_HVT ctmi_1715 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[12] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[12] ) , .A5 ( ctmn_1360 ) , 
    .Y ( ctmn_1361 ) ) ;
AO22X1_HVT ctmi_1716 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[12] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[12] ) , .Y ( ctmn_1360 ) ) ;
AO222X1_HVT ctmi_1717 ( .A1 ( ctmn_1260 ) , .A2 ( mem_0_[12] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[12] ) , .A5 ( ctmn_1258 ) , 
    .A6 ( mem_7_[12] ) , .Y ( ctmn_1364_CDR1 ) ) ;
AO221X1_HVT ctmi_592 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[12] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[12] ) , .A5 ( ctmn_259 ) , 
    .Y ( dout[12] ) ) ;
AO222X1_HVT ctmi_1719 ( .A1 ( ctmn_1240 ) , .A2 ( mem_11_[13] ) , 
    .A3 ( ctmn_1231 ) , .A4 ( mem_2_[13] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[13] ) , .Y ( ctmn_1366_CDR1 ) ) ;
OR3X1_HVT ctmi_593 ( .A1 ( ctmn_1363_CDR1 ) , .A2 ( ctmn_1364_CDR1 ) , 
    .A3 ( ctmn_1359_CDR1 ) , .Y ( ctmn_259 ) ) ;
AO221X1_HVT ctmi_1721 ( .A1 ( ctmn_1246 ) , .A2 ( mem_15_[13] ) , 
    .A3 ( ctmn_1244 ) , .A4 ( mem_12_[13] ) , .A5 ( ctmn_1369_CDR1 ) , 
    .Y ( ctmn_1370_CDR1 ) ) ;
AO221X1_HVT ctmi_1722 ( .A1 ( ctmn_1245 ) , .A2 ( mem_3_[13] ) , 
    .A3 ( ctmn_1248 ) , .A4 ( mem_1_[13] ) , .A5 ( ctmn_1368 ) , 
    .Y ( ctmn_1369_CDR1 ) ) ;
AO221X1_HVT ctmi_1723 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[13] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[13] ) , .A5 ( ctmn_1367 ) , 
    .Y ( ctmn_1368 ) ) ;
AO22X1_HVT ctmi_1724 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[13] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[13] ) , .Y ( ctmn_1367 ) ) ;
AO222X1_HVT ctmi_1725 ( .A1 ( ctmn_1236 ) , .A2 ( mem_5_[13] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[13] ) , .A5 ( ctmn_1258 ) , 
    .A6 ( mem_7_[13] ) , .Y ( ctmn_1371_CDR1 ) ) ;
AO221X1_HVT ctmi_590 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[13] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[13] ) , .A5 ( ctmn_258 ) , 
    .Y ( dout[13] ) ) ;
AO222X1_HVT ctmi_1727 ( .A1 ( ctmn_1231 ) , .A2 ( mem_2_[14] ) , 
    .A3 ( ctmn_1236 ) , .A4 ( mem_5_[14] ) , .A5 ( ctmn_1240 ) , 
    .A6 ( mem_11_[14] ) , .Y ( ctmn_1373 ) ) ;
OR3X1_HVT ctmi_591 ( .A1 ( ctmn_1370_CDR1 ) , .A2 ( ctmn_1371_CDR1 ) , 
    .A3 ( ctmn_1366_CDR1 ) , .Y ( ctmn_258 ) ) ;
AO221X1_HVT ctmi_1729 ( .A1 ( ctmn_1244 ) , .A2 ( mem_12_[14] ) , 
    .A3 ( ctmn_1245 ) , .A4 ( mem_3_[14] ) , .A5 ( ctmn_1376 ) , 
    .Y ( ctmn_1377 ) ) ;
AO221X1_HVT ctmi_1730 ( .A1 ( ctmn_1246 ) , .A2 ( mem_15_[14] ) , 
    .A3 ( ctmn_1248 ) , .A4 ( mem_1_[14] ) , .A5 ( ctmn_1375 ) , 
    .Y ( ctmn_1376 ) ) ;
AO221X1_HVT ctmi_1731 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[14] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[14] ) , .A5 ( ctmn_1374 ) , 
    .Y ( ctmn_1375 ) ) ;
AO22X1_HVT ctmi_1732 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[14] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[14] ) , .Y ( ctmn_1374 ) ) ;
AO222X1_HVT ctmi_1733 ( .A1 ( ctmn_1258 ) , .A2 ( mem_7_[14] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[14] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[14] ) , .Y ( ctmn_1378 ) ) ;
AO221X1_HVT ctmi_588 ( .A1 ( ctmn_1257 ) , .A2 ( mem_4_[14] ) , 
    .A3 ( ctmn_1242 ) , .A4 ( mem_14_[14] ) , .A5 ( ctmn_257 ) , 
    .Y ( dout[14] ) ) ;
AO222X1_HVT ctmi_1735 ( .A1 ( ctmn_1231 ) , .A2 ( mem_2_[15] ) , 
    .A3 ( ctmn_1236 ) , .A4 ( mem_5_[15] ) , .A5 ( ctmn_1240 ) , 
    .A6 ( mem_11_[15] ) , .Y ( ctmn_1380_CDR1 ) ) ;
OR3X1_HVT ctmi_589 ( .A1 ( ctmn_1377 ) , .A2 ( ctmn_1378 ) , 
    .A3 ( ctmn_1373 ) , .Y ( ctmn_257 ) ) ;
AO221X1_HVT ctmi_1737 ( .A1 ( ctmn_1245 ) , .A2 ( mem_3_[15] ) , 
    .A3 ( ctmn_1244 ) , .A4 ( mem_12_[15] ) , .A5 ( ctmn_1383_CDR1 ) , 
    .Y ( ctmn_1384_CDR1 ) ) ;
AO221X1_HVT ctmi_1738 ( .A1 ( ctmn_1246 ) , .A2 ( mem_15_[15] ) , 
    .A3 ( ctmn_1248 ) , .A4 ( mem_1_[15] ) , .A5 ( ctmn_1382 ) , 
    .Y ( ctmn_1383_CDR1 ) ) ;
AO221X1_HVT ctmi_1739 ( .A1 ( ctmn_1249 ) , .A2 ( mem_6_[15] ) , 
    .A3 ( ctmn_1250 ) , .A4 ( mem_8_[15] ) , .A5 ( ctmn_1381 ) , 
    .Y ( ctmn_1382 ) ) ;
AO22X1_HVT ctmi_1740 ( .A1 ( ctmn_1251 ) , .A2 ( mem_10_[15] ) , 
    .A3 ( ctmn_1252 ) , .A4 ( mem_13_[15] ) , .Y ( ctmn_1381 ) ) ;
AO222X1_HVT ctmi_1741 ( .A1 ( ctmn_1260 ) , .A2 ( mem_0_[15] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[15] ) , .A5 ( ctmn_1258 ) , 
    .A6 ( mem_7_[15] ) , .Y ( ctmn_1385_CDR1 ) ) ;
SDFFX1_HVT mem_reg_0__15_ ( .D ( din[15] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[15] ) ) ;
AO222X1_HVT ctmi_1629 ( .A1 ( ctmn_1258 ) , .A2 ( mem_7_[1] ) , 
    .A3 ( ctmn_1259 ) , .A4 ( mem_9_[1] ) , .A5 ( ctmn_1260 ) , 
    .A6 ( mem_0_[1] ) , .Y ( ctmn_1287 ) ) ;
AO222X1_HVT ctmi_1547 ( .A1 ( mem_5_[0] ) , .A2 ( ctmn_1236 ) , 
    .A3 ( mem_11_[0] ) , .A4 ( ctmn_1240 ) , .A5 ( mem_2_[0] ) , 
    .A6 ( ctmn_1231 ) , .Y ( ctmn_1241_CDR1 ) ) ;
INVX0_HVT ctmi_808 ( .A ( N32 ) , .Y ( clkgt_enable_net_1 ) ) ;
AND2X4_HVT ctmi_1548 ( .A1 ( ctmn_1228 ) , .A2 ( phfnn_467 ) , 
    .Y ( ctmn_1231 ) ) ;
AND2X1_HVT ctmi_1549 ( .A1 ( ctmn_1226 ) , .A2 ( ctmn_1227 ) , 
    .Y ( ctmn_1228 ) ) ;
OR3X1_HVT ctmi_587 ( .A1 ( ctmn_1384_CDR1 ) , .A2 ( ctmn_1385_CDR1 ) , 
    .A3 ( ctmn_1380_CDR1 ) , .Y ( ctmn_256 ) ) ;
INVX4_HVT HFSINV_1303_1050 ( .A ( ctmn_1222 ) , .Y ( empty ) ) ;
NAND2X0_HVT ctmi_1552 ( .A1 ( rd_ptr[1] ) , .A2 ( N32 ) , .Y ( ctmn_1229 ) ) ;
SDFFX1_HVT mem_reg_0__14_ ( .D ( din[14] ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_mem_reg ) , .Q ( mem_0_[14] ) ) ;
NOR4X1_HVT ctmi_1534 ( .A1 ( count[1] ) , .A2 ( count[0] ) , 
    .A3 ( count[3] ) , .A4 ( count[2] ) , .Y ( ctmn_1220 ) ) ;
INVX0_HVT ctmi_31 ( .A ( ctmn_1223 ) , .Y ( full ) ) ;
INVX0_HVT phfnr_buf_979 ( .A ( ctmn_1389 ) , .Y ( phfnn_472 ) ) ;
AND3X4_HVT ctmi_1570 ( .A1 ( rd_ptr[3] ) , .A2 ( rd_ptr[2] ) , 
    .A3 ( phfnn_468 ) , .Y ( ctmn_1246 ) ) ;
AND2X2_HVT ctmi_1533 ( .A1 ( ctmn_1220 ) , .A2 ( ctmn_1221 ) , 
    .Y ( ctmn_1222 ) ) ;
AND2X4_HVT ctmi_1554 ( .A1 ( ctmn_1232 ) , .A2 ( phfnn_470 ) , 
    .Y ( ctmn_1236 ) ) ;
AND2X1_HVT ctmi_1555 ( .A1 ( ctmn_1226 ) , .A2 ( rd_ptr[2] ) , 
    .Y ( ctmn_1232 ) ) ;
NAND2X0_HVT ctmi_1556 ( .A1 ( rd_ptr[0] ) , .A2 ( ctmn_1233 ) , 
    .Y ( ctmn_1234 ) ) ;
CGLPPRX2_HVT clock_gate_wr_ptr_reg_18 ( .SE ( 1'b0 ) , 
    .EN ( clkgt_enable_net_3 ) , .CLK ( clk_clock_gate_wr_ptr_reg ) , 
    .GCLK ( clk_clock_gate_wr_ptr_reg_clock_gate_wr_ptr_reg_18 ) ) ;
INVX0_HVT ctmi_809 ( .A ( N27 ) , .Y ( clkgt_enable_net_3 ) ) ;
AND2X4_HVT ctmi_1559 ( .A1 ( phfnn_468 ) , .A2 ( ctmn_1239 ) , 
    .Y ( ctmn_1240 ) ) ;
NAND2X0_HVT ctmi_1560 ( .A1 ( rd_ptr[0] ) , .A2 ( rd_ptr[1] ) , 
    .Y ( ctmn_1237 ) ) ;
AND2X1_HVT ctmi_1562 ( .A1 ( ctmn_1227 ) , .A2 ( rd_ptr[3] ) , 
    .Y ( ctmn_1239 ) ) ;
AND3X4_HVT ctmi_1563 ( .A1 ( rd_ptr[3] ) , .A2 ( rd_ptr[2] ) , 
    .A3 ( phfnn_467 ) , .Y ( ctmn_1242 ) ) ;
AO221X1_HVT ctmi_1565 ( .A1 ( mem_12_[0] ) , .A2 ( ctmn_1244 ) , 
    .A3 ( mem_3_[0] ) , .A4 ( ctmn_1245 ) , .A5 ( ctmn_1255_CDR1 ) , 
    .Y ( ctmn_1256_CDR1 ) ) ;
AND3X4_HVT ctmi_1566 ( .A1 ( rd_ptr[3] ) , .A2 ( rd_ptr[2] ) , 
    .A3 ( ctmn_1243 ) , .Y ( ctmn_1244 ) ) ;
AND2X1_HVT ctmi_1567 ( .A1 ( N32 ) , .A2 ( ctmn_1233 ) , .Y ( ctmn_1243 ) ) ;
AND2X4_HVT ctmi_1568 ( .A1 ( phfnn_468 ) , .A2 ( ctmn_1228 ) , 
    .Y ( ctmn_1245 ) ) ;
AO221X1_HVT ctmi_1569 ( .A1 ( mem_1_[0] ) , .A2 ( ctmn_1248 ) , 
    .A3 ( mem_15_[0] ) , .A4 ( ctmn_1246 ) , .A5 ( ctmn_1254_CDR1 ) , 
    .Y ( ctmn_1255_CDR1 ) ) ;
AND2X4_HVT ctmi_1572 ( .A1 ( phfnn_470 ) , .A2 ( ctmn_1228 ) , 
    .Y ( ctmn_1248 ) ) ;
AO221X1_HVT ctmi_1573 ( .A1 ( mem_8_[0] ) , .A2 ( ctmn_1250 ) , 
    .A3 ( mem_6_[0] ) , .A4 ( ctmn_1249 ) , .A5 ( ctmn_1253 ) , 
    .Y ( ctmn_1254_CDR1 ) ) ;
AND2X4_HVT ctmi_1574 ( .A1 ( ctmn_1232 ) , .A2 ( phfnn_467 ) , 
    .Y ( ctmn_1249 ) ) ;
AND2X4_HVT ctmi_1575 ( .A1 ( ctmn_1243 ) , .A2 ( ctmn_1239 ) , 
    .Y ( ctmn_1250 ) ) ;
AO22X1_HVT ctmi_1576 ( .A1 ( mem_10_[0] ) , .A2 ( ctmn_1251 ) , 
    .A3 ( mem_13_[0] ) , .A4 ( ctmn_1252 ) , .Y ( ctmn_1253 ) ) ;
AND2X4_HVT ctmi_1577 ( .A1 ( ctmn_1239 ) , .A2 ( phfnn_467 ) , 
    .Y ( ctmn_1251 ) ) ;
AND3X4_HVT ctmi_1578 ( .A1 ( rd_ptr[3] ) , .A2 ( rd_ptr[2] ) , 
    .A3 ( phfnn_470 ) , .Y ( ctmn_1252 ) ) ;
AND2X4_HVT ctmi_1579 ( .A1 ( ctmn_1232 ) , .A2 ( ctmn_1243 ) , 
    .Y ( ctmn_1257 ) ) ;
AO222X1_HVT ctmi_1580 ( .A1 ( mem_7_[0] ) , .A2 ( ctmn_1258 ) , 
    .A3 ( mem_0_[0] ) , .A4 ( ctmn_1260 ) , .A5 ( mem_9_[0] ) , 
    .A6 ( ctmn_1259 ) , .Y ( ctmn_1261_CDR1 ) ) ;
AND2X4_HVT ctmi_1581 ( .A1 ( ctmn_1232 ) , .A2 ( phfnn_468 ) , 
    .Y ( ctmn_1258 ) ) ;
AND2X4_HVT ctmi_1582 ( .A1 ( phfnn_470 ) , .A2 ( ctmn_1239 ) , 
    .Y ( ctmn_1259 ) ) ;
AND2X4_HVT ctmi_1583 ( .A1 ( ctmn_1243 ) , .A2 ( ctmn_1228 ) , 
    .Y ( ctmn_1260 ) ) ;
endmodule


module switch_4port_I_port0_port_if__I_port1_port_if__I_port2_port_if__I_port3_port_if__ ( 
    clk , rst_n , port0_clk , port0_rst_n , port0_valid_in , port0_source_in , 
    port0_target_in , port0_data_in , port0_valid_out , port0_source_out , 
    port0_target_out , port0_data_out , port1_clk , port1_rst_n , 
    port1_valid_in , port1_source_in , port1_target_in , port1_data_in , 
    port1_valid_out , port1_source_out , port1_target_out , port1_data_out , 
    port2_clk , port2_rst_n , port2_valid_in , port2_source_in , 
    port2_target_in , port2_data_in , port2_valid_out , port2_source_out , 
    port2_target_out , port2_data_out , port3_clk , port3_rst_n , 
    port3_valid_in , port3_source_in , port3_target_in , port3_data_in , 
    port3_valid_out , port3_source_out , port3_target_out , port3_data_out ) ;
input  clk ;
input  rst_n ;
input  port0_clk ;
input  port0_rst_n ;
inout  port0_valid_in ;
inout  [3:0] port0_source_in ;
inout  [3:0] port0_target_in ;
inout  [7:0] port0_data_in ;
inout  port0_valid_out ;
inout  [3:0] port0_source_out ;
inout  [3:0] port0_target_out ;
inout  [7:0] port0_data_out ;
input  port1_clk ;
input  port1_rst_n ;
inout  port1_valid_in ;
inout  [3:0] port1_source_in ;
inout  [3:0] port1_target_in ;
inout  [7:0] port1_data_in ;
inout  port1_valid_out ;
inout  [3:0] port1_source_out ;
inout  [3:0] port1_target_out ;
inout  [7:0] port1_data_out ;
input  port2_clk ;
input  port2_rst_n ;
inout  port2_valid_in ;
inout  [3:0] port2_source_in ;
inout  [3:0] port2_target_in ;
inout  [7:0] port2_data_in ;
inout  port2_valid_out ;
inout  [3:0] port2_source_out ;
inout  [3:0] port2_target_out ;
inout  [7:0] port2_data_out ;
input  port3_clk ;
input  port3_rst_n ;
inout  port3_valid_in ;
inout  [3:0] port3_source_in ;
inout  [3:0] port3_target_in ;
inout  [7:0] port3_data_in ;
inout  port3_valid_out ;
inout  [3:0] port3_source_out ;
inout  [3:0] port3_target_out ;
inout  [7:0] port3_data_out ;

wire [0:3] in_fifo_wr_en ;
wire [0:3] in_fifo_rd_en ;
wire [15:0] in_fifo_dout_0_ ;
wire [0:3] in_fifo_full ;
wire [15:0] in_fifo_dout_1_ ;
wire [0:3] in_fifo_empty ;
wire [15:0] in_fifo_dout_2_ ;
wire [15:0] in_fifo_dout_3_ ;
wire [3:0] in_source_0_ ;
wire [3:0] in_target_0_ ;
wire [3:0] parsed_tgt_0_ ;
wire [0:3] parsed_drop ;
wire [3:0] parsed_tgt_1_ ;
wire [3:0] parsed_tgt_2_ ;
wire [3:0] parsed_tgt_3_ ;
wire [1:0] state ;
wire [0:3] grant_valid_q ;
wire [3:0] pending_mask_0_ ;
wire [3:0] pending_mask_1_ ;
wire [3:0] pending_mask_2_ ;
wire [3:0] pending_mask_3_ ;
wire [1:0] grant_idx_q_0_ ;
wire [1:0] grant_idx_q_1_ ;
wire [1:0] grant_idx_q_2_ ;
wire [1:0] grant_idx_q_3_ ;
wire [1:0] rr_ptr_0_ ;
wire [1:0] rr_ptr_1_ ;
wire [1:0] rr_ptr_2_ ;
wire [1:0] rr_ptr_3_ ;
wire [0:3] sp_valid_in ;
wire [3:0] sp_source_in_0_ ;
wire [3:0] sp_target_in_0_ ;
wire [7:0] sp_data_in_0_ ;
wire [3:0] sp_source_in_1_ ;
wire [3:0] sp_target_in_1_ ;
wire [7:0] sp_data_in_1_ ;
wire [3:0] sp_source_in_2_ ;
wire [3:0] sp_target_in_2_ ;
wire [7:0] sp_data_in_2_ ;
wire [3:0] sp_source_in_3_ ;
wire [3:0] sp_target_in_3_ ;
wire [7:0] sp_data_in_3_ ;

fifo_sync_WIDTH16_DEPTH16_0 GEN_IN_FIFO_0__u_in_fifo ( .clk ( clk ) , 
    .rst_n ( HFSNET_9 ) , .wr_en ( in_fifo_wr_en[0] ) ,
    .din ( { port0_source_in[3] , port0_source_in[2] , port0_source_in[1] , 
        port0_source_in[0] , port0_target_in[3] , port0_target_in[2] , 
        port0_target_in[1] , port0_target_in[0] , port0_data_in[7] , 
        port0_data_in[6] , port0_data_in[5] , port0_data_in[4] , 
        port0_data_in[3] , port0_data_in[2] , port0_data_in[1] , 
        port0_data_in[0] } ) ,
    .rd_en ( in_fifo_rd_en[0] ) , .dout ( in_fifo_dout_0_ ) , 
    .full ( in_fifo_full[0] ) , .empty ( in_fifo_empty[0] ) , 
    .ctmn_1222 ( HFSNET_3 ) , .HFSNET_2 ( rst_n ) ) ;
fifo_sync_WIDTH16_DEPTH16_1 GEN_IN_FIFO_1__u_in_fifo ( .clk ( clk ) , 
    .rst_n ( HFSNET_6 ) , .wr_en ( in_fifo_wr_en[1] ) ,
    .din ( { port1_source_in[3] , port1_source_in[2] , port1_source_in[1] , 
        port1_source_in[0] , port1_target_in[3] , port1_target_in[2] , 
        port1_target_in[1] , port1_target_in[0] , port1_data_in[7] , 
        port1_data_in[6] , port1_data_in[5] , port1_data_in[4] , 
        port1_data_in[3] , port1_data_in[2] , port1_data_in[1] , 
        port1_data_in[0] } ) ,
    .rd_en ( in_fifo_rd_en[1] ) , .dout ( in_fifo_dout_1_ ) , 
    .full ( in_fifo_full[1] ) , .empty ( in_fifo_empty[1] ) ) ;
fifo_sync_WIDTH16_DEPTH16_2 GEN_IN_FIFO_2__u_in_fifo ( .clk ( clk ) , 
    .rst_n ( HFSNET_5 ) , .wr_en ( in_fifo_wr_en[2] ) ,
    .din ( { port2_source_in[3] , port2_source_in[2] , port2_source_in[1] , 
        port2_source_in[0] , port2_target_in[3] , port2_target_in[2] , 
        port2_target_in[1] , port2_target_in[0] , port2_data_in[7] , 
        port2_data_in[6] , port2_data_in[5] , port2_data_in[4] , 
        port2_data_in[3] , port2_data_in[2] , port2_data_in[1] , 
        port2_data_in[0] } ) ,
    .rd_en ( in_fifo_rd_en[2] ) , .dout ( in_fifo_dout_2_ ) , 
    .full ( in_fifo_full[2] ) , .empty ( in_fifo_empty[2] ) , 
    .ctmn_1222 ( HFSNET_4 ) , .HFSNET_2 ( HFSNET_6 ) ) ;
fifo_sync_WIDTH16_DEPTH16 GEN_IN_FIFO_3__u_in_fifo ( .clk ( clk ) , 
    .rst_n ( HFSNET_5 ) , .wr_en ( in_fifo_wr_en[3] ) ,
    .din ( { port3_source_in[3] , port3_source_in[2] , port3_source_in[1] , 
        port3_source_in[0] , port3_target_in[3] , port3_target_in[2] , 
        port3_target_in[1] , port3_target_in[0] , port3_data_in[7] , 
        port3_data_in[6] , port3_data_in[5] , port3_data_in[4] , 
        port3_data_in[3] , port3_data_in[2] , port3_data_in[1] , 
        port3_data_in[0] } ) ,
    .rd_en ( in_fifo_rd_en[3] ) , .dout ( in_fifo_dout_3_ ) , 
    .full ( in_fifo_full[3] ) , .empty ( in_fifo_empty[3] ) , 
    .HFSNET_1 ( HFSNET_8 ) , .HFSNET_2 ( HFSNET_9 ) ) ;
packet_parser_NUM_PORTS4_ADDR_WIDTH4_0 GEN_PARSER_0__u_parser ( 
    .source_in ( in_source_0_ ) , .target_in ( in_target_0_ ) , 
    .target_eff ( parsed_tgt_0_ ) , .drop ( parsed_drop[0] ) ) ;
packet_parser_NUM_PORTS4_ADDR_WIDTH4_1 GEN_PARSER_1__u_parser (
    .source_in ( { B_NET_1539 , B_NET_1540 , B_NET_1541 , B_NET_1542 } ) ,
    .target_in ( { B_NET_1535 , B_NET_1536 , B_NET_1537 , B_NET_1538 } ) ,
    .target_eff ( parsed_tgt_1_ ) , .drop ( parsed_drop[1] ) ) ;
packet_parser_NUM_PORTS4_ADDR_WIDTH4_2 GEN_PARSER_2__u_parser (
    .source_in ( { B_NET_1560 , B_NET_1561 , B_NET_1562 , B_NET_1563 } ) ,
    .target_in ( { B_NET_1556 , B_NET_1557 , B_NET_1558 , HFSNET_1 } ) ,
    .target_eff ( parsed_tgt_2_ ) , .drop ( parsed_drop[2] ) , 
    .HFSNET_0 ( B_NET_1559 ) ) ;
packet_parser_NUM_PORTS4_ADDR_WIDTH4 GEN_PARSER_3__u_parser (
    .source_in ( { B_NET_1581 , B_NET_1582 , B_NET_1583 , B_NET_1584 } ) ,
    .target_in ( { B_NET_1577 , B_NET_1578 , B_NET_1579 , B_NET_1580 } ) ,
    .target_eff ( parsed_tgt_3_ ) , .drop ( parsed_drop[3] ) ) ;
AND2X1_HVT ctmi_1511 ( .A1 ( phfnn_430 ) , .A2 ( in_fifo_dout_1_[10] ) , 
    .Y ( B_NET_1536 ) ) ;
AND2X1_HVT ctmi_1512 ( .A1 ( phfnn_430 ) , .A2 ( in_fifo_dout_1_[9] ) , 
    .Y ( B_NET_1537 ) ) ;
AND2X1_HVT ctmi_1513 ( .A1 ( phfnn_430 ) , .A2 ( in_fifo_dout_1_[8] ) , 
    .Y ( B_NET_1538 ) ) ;
AND2X1_HVT ctmi_1514 ( .A1 ( phfnn_430 ) , .A2 ( in_fifo_dout_1_[15] ) , 
    .Y ( B_NET_1539 ) ) ;
AND2X1_HVT ctmi_1515 ( .A1 ( phfnn_430 ) , .A2 ( in_fifo_dout_1_[14] ) , 
    .Y ( B_NET_1540 ) ) ;
SDFFX1_HVT grant_valid_q_reg_2_ ( .D ( N9 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_grant_idx_q_reg ) , .Q ( grant_valid_q[2] ) ) ;
SDFFX1_HVT pending_mask_reg_1__3_ ( .D ( N18 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_pending_mask_reg ) , .Q ( pending_mask_1_[3] ) ) ;
NOR4X1_HVT ctmi_1906 ( .A1 ( ctmn_1773 ) , .A2 ( ctmn_1756 ) , 
    .A3 ( in_fifo_empty[1] ) , .A4 ( parsed_drop[1] ) , .Y ( ctmn_1774 ) ) ;
SDFFX1_HVT grant_valid_q_reg_3_ ( .D ( N10 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_grant_idx_q_reg ) , .Q ( grant_valid_q[3] ) , 
    .QN ( ctmn_1640 ) ) ;
SDFFSSRX2_HVT grant_idx_q_reg_0__0_ ( .RSTB ( N7 ) , .SETB ( 1'b1 ) , 
    .D ( ctmn_1732 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_grant_idx_q_reg ) , .Q ( grant_idx_q_0_[0] ) ) ;
SDFFX1_HVT pending_mask_reg_0__2_ ( .D ( N15 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_pending_mask_reg ) , .Q ( pending_mask_0_[2] ) ) ;
SDFFX1_HVT pending_mask_reg_0__1_ ( .D ( N16 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_pending_mask_reg ) , .Q ( pending_mask_0_[1] ) ) ;
SDFFX1_HVT pending_mask_reg_0__0_ ( .D ( N17 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_pending_mask_reg ) , .Q ( pending_mask_0_[0] ) ) ;
SDFFSSRX2_HVT grant_idx_q_reg_1__1_ ( .RSTB ( 1'b1 ) , .SETB ( N8 ) , 
    .D ( ctmn_1749 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_grant_idx_q_reg ) , .Q ( ctmn_1600 ) , 
    .QN ( grant_idx_q_1_[1] ) ) ;
SDFFX1_HVT pending_mask_reg_1__2_ ( .D ( N19 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_pending_mask_reg ) , .Q ( pending_mask_1_[2] ) ) ;
SDFFX1_HVT pending_mask_reg_1__1_ ( .D ( N20 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_pending_mask_reg ) , .Q ( pending_mask_1_[1] ) ) ;
SDFFX1_HVT pending_mask_reg_1__0_ ( .D ( N21 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_pending_mask_reg ) , .Q ( pending_mask_1_[0] ) ) ;
SDFFX1_HVT pending_mask_reg_2__3_ ( .D ( N22 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_pending_mask_reg ) , .Q ( pending_mask_2_[3] ) ) ;
SDFFX1_HVT pending_mask_reg_2__2_ ( .D ( N23 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_pending_mask_reg ) , .Q ( pending_mask_2_[2] ) ) ;
SDFFX1_HVT pending_mask_reg_2__1_ ( .D ( N24 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_pending_mask_reg ) , .Q ( pending_mask_2_[1] ) ) ;
SDFFX1_HVT pending_mask_reg_2__0_ ( .D ( N25 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_pending_mask_reg ) , .Q ( pending_mask_2_[0] ) ) ;
SDFFX1_HVT pending_mask_reg_3__3_ ( .D ( N26 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_pending_mask_reg ) , .Q ( pending_mask_3_[3] ) ) ;
SDFFX1_HVT pending_mask_reg_3__2_ ( .D ( N27 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_pending_mask_reg ) , .Q ( pending_mask_3_[2] ) ) ;
SDFFX1_HVT pending_mask_reg_3__1_ ( .D ( N28 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_pending_mask_reg ) , .Q ( pending_mask_3_[1] ) ) ;
SDFFX1_HVT pending_mask_reg_3__0_ ( .D ( N29 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_pending_mask_reg ) , .Q ( pending_mask_3_[0] ) ) ;
OAI222X1_HVT ctmi_324 ( .A1 ( ctmn_1734 ) , .A2 ( ctmn_1736 ) , 
    .A3 ( ctmn_1734 ) , .A4 ( ctmn_1550 ) , .A5 ( ctmn_1556 ) , 
    .A6 ( ctmn_1731 ) , .Y ( ctmn_1753 ) ) ;
SDFFX1_HVT pending_mask_reg_0__3_ ( .D ( N14 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_pending_mask_reg ) , .Q ( pending_mask_0_[3] ) ) ;
SDFFSSRX2_HVT grant_idx_q_reg_1__0_ ( .RSTB ( N8 ) , .SETB ( 1'b1 ) , 
    .D ( ctmn_1722 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_grant_idx_q_reg ) , .Q ( grant_idx_q_1_[0] ) , 
    .QN ( ctmn_1602 ) ) ;
SDFFSSRX2_HVT grant_idx_q_reg_2__1_ ( .RSTB ( 1'b1 ) , .SETB ( N9 ) , 
    .D ( ctmn_1745 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_grant_idx_q_reg ) , .Q ( ctmn_1621 ) , 
    .QN ( grant_idx_q_2_[1] ) ) ;
SDFFSSRX2_HVT grant_idx_q_reg_2__0_ ( .RSTB ( N9 ) , .SETB ( 1'b1 ) , 
    .D ( ctmn_1707 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_grant_idx_q_reg ) , .Q ( grant_idx_q_2_[0] ) , 
    .QN ( ctmn_1617 ) ) ;
SDFFSSRX2_HVT grant_idx_q_reg_3__1_ ( .RSTB ( 1'b1 ) , .SETB ( N10 ) , 
    .D ( ctmn_1741 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_grant_idx_q_reg ) , .QN ( grant_idx_q_3_[1] ) ) ;
SDFFSSRX2_HVT grant_idx_q_reg_3__0_ ( .RSTB ( N10 ) , .SETB ( 1'b1 ) , 
    .D ( ctmn_1697 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_grant_idx_q_reg ) , .Q ( grant_idx_q_3_[0] ) , 
    .QN ( ctmn_1641 ) ) ;
INVX0_HVT phfnr_buf_934 ( .A ( in_fifo_full[0] ) , .Y ( phfnn_427 ) ) ;
SDFFX1_HVT rr_ptr_reg_0__0_ ( .D ( N39 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_grant_idx_q_reg ) , .Q ( rr_ptr_0_[0] ) , 
    .QN ( ctmn_1547 ) ) ;
SDFFX1_HVT rr_ptr_reg_1__0_ ( .D ( N41 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_grant_idx_q_reg ) , .Q ( rr_ptr_1_[0] ) , 
    .QN ( ctmn_1516 ) ) ;
SDFFX1_HVT rr_ptr_reg_0__1_ ( .D ( N38 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_grant_idx_q_reg ) , .Q ( rr_ptr_0_[1] ) , 
    .QN ( phfnn_154 ) ) ;
SDFFX1_HVT rr_ptr_reg_2__0_ ( .D ( N43 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_grant_idx_q_reg ) , .Q ( rr_ptr_2_[0] ) , 
    .QN ( ctmn_1533 ) ) ;
SDFFX1_HVT rr_ptr_reg_1__1_ ( .D ( N40 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_grant_idx_q_reg ) , .Q ( rr_ptr_1_[1] ) , 
    .QN ( phfnn_155 ) ) ;
SDFFX1_HVT rr_ptr_reg_3__0_ ( .D ( N45 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_grant_idx_q_reg ) , .Q ( rr_ptr_3_[0] ) , 
    .QN ( ctmn_1561 ) ) ;
SDFFX1_HVT rr_ptr_reg_2__1_ ( .D ( N42 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_grant_idx_q_reg ) , .Q ( rr_ptr_2_[1] ) , 
    .QN ( phfnn_156 ) ) ;
SDFFX1_HVT grant_valid_q_reg_0_ ( .D ( N7 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_grant_idx_q_reg ) , .Q ( grant_valid_q[0] ) , 
    .QN ( ctmn_1582 ) ) ;
SDFFX1_HVT rr_ptr_reg_3__1_ ( .D ( N44 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_grant_idx_q_reg ) , .Q ( rr_ptr_3_[1] ) , 
    .QN ( phfnn_157 ) ) ;
switch_port_ADDR_WIDTH4_DATA_WIDTH8_0 u_port0 ( .clk ( clk ) , 
    .rst_n ( HFSNET_6 ) , .valid_in ( sp_valid_in[0] ) , 
    .source_in ( sp_source_in_0_ ) , .target_in ( sp_target_in_0_ ) , 
    .data_in ( sp_data_in_0_ ) , .valid_out ( port0_valid_out ) , 
    .source_out ( port0_source_out ) , .target_out ( port0_target_out ) , 
    .data_out ( port0_data_out ) , .HFSNET_0 ( rst_n ) ) ;
switch_port_ADDR_WIDTH4_DATA_WIDTH8_1 u_port1 ( .clk ( clk ) , 
    .rst_n ( HFSNET_6 ) , .valid_in ( sp_valid_in[1] ) , 
    .source_in ( sp_source_in_1_ ) , .target_in ( sp_target_in_1_ ) , 
    .data_in ( sp_data_in_1_ ) , .valid_out ( port1_valid_out ) , 
    .source_out ( port1_source_out ) , .target_out ( port1_target_out ) , 
    .data_out ( port1_data_out ) , .HFSNET_0 ( HFSNET_7 ) , 
    .HFSNET_1 ( HFSNET_9 ) ) ;
switch_port_ADDR_WIDTH4_DATA_WIDTH8_2 u_port2 ( .clk ( clk ) , 
    .rst_n ( HFSNET_6 ) , .valid_in ( sp_valid_in[2] ) , 
    .source_in ( sp_source_in_2_ ) , .target_in ( sp_target_in_2_ ) , 
    .data_in ( sp_data_in_2_ ) , .valid_out ( port2_valid_out ) , 
    .source_out ( port2_source_out ) , .target_out ( port2_target_out ) , 
    .data_out ( port2_data_out ) , .HFSNET_0 ( HFSNET_8 ) ) ;
switch_port_ADDR_WIDTH4_DATA_WIDTH8 u_port3 ( .clk ( clk ) , 
    .rst_n ( HFSNET_8 ) , .valid_in ( sp_valid_in[3] ) , 
    .source_in ( sp_source_in_3_ ) , .target_in ( sp_target_in_3_ ) , 
    .data_in ( sp_data_in_3_ ) , .valid_out ( port3_valid_out ) , 
    .source_out ( port3_source_out ) , .target_out ( port3_target_out ) , 
    .data_out ( port3_data_out ) , .HFSNET_0 ( rst_n ) ) ;
SDFFX1_HVT state_reg_0_ ( .D ( N12 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk ) , .Q ( state[0] ) , .QN ( ctmn_1514 ) ) ;
AND2X1_HVT ctmi_1516 ( .A1 ( phfnn_430 ) , .A2 ( in_fifo_dout_1_[13] ) , 
    .Y ( B_NET_1541 ) ) ;
AND2X1_HVT ctmi_1517 ( .A1 ( phfnn_430 ) , .A2 ( in_fifo_dout_1_[12] ) , 
    .Y ( B_NET_1542 ) ) ;
NAND2X0_HVT ctmi_1518 ( .A1 ( HFSNET_5 ) , .A2 ( ctmn_1514 ) , .Y ( N13 ) ) ;
AND3X1_HVT ctmi_1520 ( .A1 ( ctmn_1514 ) , .A2 ( ctmn_1515 ) , 
    .A3 ( HFSNET_8 ) , .Y ( N12 ) ) ;
AND2X1_HVT ctmi_1522 ( .A1 ( phfnn_457 ) , .A2 ( HFSNET_7 ) , .Y ( N8 ) ) ;
AND2X1_HVT ctmi_1822 ( .A1 ( phfnn_434 ) , .A2 ( in_fifo_dout_3_[11] ) , 
    .Y ( B_NET_1577 ) ) ;
OA221X1_HVT ctmi_1872 ( .A1 ( phfnn_463 ) , .A2 ( phfnn_182 ) , 
    .A3 ( phfnn_463 ) , .A4 ( rr_ptr_0_[0] ) , .A5 ( HFSNET_7 ) , .Y ( N39 ) ) ;
SDFFSSRX2_HVT grant_idx_q_reg_0__1_ ( .RSTB ( 1'b1 ) , .SETB ( N7 ) , 
    .D ( ctmn_1753 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_grant_idx_q_reg ) , .Q ( ctmn_1579 ) , 
    .QN ( grant_idx_q_0_[1] ) ) ;
NBUFFX4_HVT HFSBUF_592_1054 ( .A ( rst_n ) , .Y ( HFSNET_5 ) ) ;
OA221X1_HVT ctmi_1875 ( .A1 ( ctmn_1752 ) , .A2 ( ctmn_1753 ) , 
    .A3 ( ctmn_1752 ) , .A4 ( ctmn_1732 ) , .A5 ( HFSNET_7 ) , .Y ( N38 ) ) ;
INVX0_HVT phfnr_buf_936 ( .A ( in_fifo_full[1] ) , .Y ( phfnn_429 ) ) ;
INVX0_HVT phfnr_buf_968 ( .A ( ctmn_1722 ) , .Y ( phfnn_461 ) ) ;
AO22X1_HVT ctmi_1878 ( .A1 ( HFSNET_8 ) , .A2 ( ctmn_1755 ) , 
    .A3 ( parsed_tgt_3_[0] ) , .A4 ( ctmn_1758 ) , .Y ( N29 ) ) ;
OA21X1_HVT ctmi_1879 ( .A1 ( ctmn_1754 ) , .A2 ( HFSNET_2 ) , 
    .A3 ( pending_mask_3_[0] ) , .Y ( ctmn_1755 ) ) ;
NAND3X0_RVT ctmi_1880 ( .A1 ( grant_valid_q[0] ) , .A2 ( grant_idx_q_0_[1] ) , 
    .A3 ( grant_idx_q_0_[0] ) , .Y ( ctmn_1754 ) ) ;
NOR4X1_HVT ctmi_1881 ( .A1 ( ctmn_1756 ) , .A2 ( ctmn_1757 ) , 
    .A3 ( in_fifo_empty[3] ) , .A4 ( parsed_drop[3] ) , .Y ( ctmn_1758 ) ) ;
NAND2X0_RVT ctmi_1882 ( .A1 ( HFSNET_8 ) , .A2 ( HFSNET_2 ) , 
    .Y ( ctmn_1756 ) ) ;
AND2X1_HVT ctmi_1540 ( .A1 ( phfnn_458 ) , .A2 ( HFSNET_7 ) , .Y ( N9 ) ) ;
OA221X1_HVT ctmi_1866 ( .A1 ( phfnn_461 ) , .A2 ( phfnn_180 ) , 
    .A3 ( phfnn_461 ) , .A4 ( rr_ptr_1_[0] ) , .A5 ( HFSNET_7 ) , .Y ( N41 ) ) ;
INVX2_HVT phfnr_buf_937 ( .A ( in_fifo_empty[1] ) , .Y ( phfnn_430 ) ) ;
INVX0_HVT phfnr_buf_938 ( .A ( in_fifo_full[2] ) , .Y ( phfnn_431 ) ) ;
OA221X1_HVT ctmi_1869 ( .A1 ( ctmn_1748 ) , .A2 ( ctmn_1749 ) , 
    .A3 ( ctmn_1748 ) , .A4 ( ctmn_1722 ) , .A5 ( HFSNET_7 ) , .Y ( N40 ) ) ;
NBUFFX8_HVT HFSBUF_490_1055 ( .A ( rst_n ) , .Y ( HFSNET_6 ) ) ;
INVX0_HVT phfnr_buf_969 ( .A ( ctmn_1707 ) , .Y ( phfnn_462 ) ) ;
OR4X1_HVT ctmi_1883 ( .A1 ( pending_mask_3_[1] ) , 
    .A2 ( pending_mask_3_[2] ) , .A3 ( pending_mask_3_[0] ) , 
    .A4 ( pending_mask_3_[3] ) , .Y ( ctmn_1757 ) ) ;
AO22X1_HVT ctmi_1884 ( .A1 ( HFSNET_8 ) , .A2 ( ctmn_1760 ) , 
    .A3 ( parsed_tgt_3_[1] ) , .A4 ( ctmn_1758 ) , .Y ( N28 ) ) ;
OA21X1_HVT ctmi_1885 ( .A1 ( ctmn_1759 ) , .A2 ( HFSNET_2 ) , 
    .A3 ( pending_mask_3_[1] ) , .Y ( ctmn_1760 ) ) ;
NAND3X0_HVT ctmi_1886 ( .A1 ( grant_valid_q[1] ) , .A2 ( grant_idx_q_1_[1] ) , 
    .A3 ( grant_idx_q_1_[0] ) , .Y ( ctmn_1759 ) ) ;
AO22X1_HVT ctmi_1887 ( .A1 ( HFSNET_8 ) , .A2 ( ctmn_1761 ) , 
    .A3 ( parsed_tgt_3_[2] ) , .A4 ( ctmn_1758 ) , .Y ( N27 ) ) ;
AND2X1_HVT ctmi_1555 ( .A1 ( phfnn_459 ) , .A2 ( HFSNET_7 ) , .Y ( N7 ) ) ;
AND2X1_HVT ctmi_1888 ( .A1 ( ctmn_1625 ) , .A2 ( pending_mask_3_[2] ) , 
    .Y ( ctmn_1761 ) ) ;
AO22X1_HVT ctmi_1889 ( .A1 ( HFSNET_8 ) , .A2 ( ctmn_1763 ) , 
    .A3 ( parsed_tgt_3_[3] ) , .A4 ( ctmn_1758 ) , .Y ( N26 ) ) ;
OA21X1_HVT ctmi_1890 ( .A1 ( ctmn_1762 ) , .A2 ( HFSNET_2 ) , 
    .A3 ( pending_mask_3_[3] ) , .Y ( ctmn_1763 ) ) ;
NAND3X0_HVT ctmi_1891 ( .A1 ( grant_valid_q[3] ) , .A2 ( grant_idx_q_3_[1] ) , 
    .A3 ( grant_idx_q_3_[0] ) , .Y ( ctmn_1762 ) ) ;
AO22X1_HVT ctmi_1892 ( .A1 ( HFSNET_8 ) , .A2 ( ctmn_1764 ) , 
    .A3 ( parsed_tgt_2_[0] ) , .A4 ( ctmn_1766 ) , .Y ( N25 ) ) ;
OA21X1_HVT ctmi_1893 ( .A1 ( ctmn_1583 ) , .A2 ( HFSNET_2 ) , 
    .A3 ( pending_mask_2_[0] ) , .Y ( ctmn_1764 ) ) ;
NOR4X1_HVT ctmi_1894 ( .A1 ( ctmn_1765 ) , .A2 ( ctmn_1756 ) , 
    .A3 ( HFSNET_4 ) , .A4 ( parsed_drop[2] ) , .Y ( ctmn_1766 ) ) ;
OR4X1_HVT ctmi_1895 ( .A1 ( pending_mask_2_[1] ) , 
    .A2 ( pending_mask_2_[2] ) , .A3 ( pending_mask_2_[0] ) , 
    .A4 ( pending_mask_2_[3] ) , .Y ( ctmn_1765 ) ) ;
AO22X1_HVT ctmi_1896 ( .A1 ( HFSNET_8 ) , .A2 ( ctmn_1768 ) , 
    .A3 ( parsed_tgt_2_[1] ) , .A4 ( ctmn_1766 ) , .Y ( N24 ) ) ;
OA21X1_HVT ctmi_1897 ( .A1 ( ctmn_1767 ) , .A2 ( HFSNET_2 ) , 
    .A3 ( pending_mask_2_[1] ) , .Y ( ctmn_1768 ) ) ;
NAND3X0_HVT ctmi_1898 ( .A1 ( grant_valid_q[1] ) , .A2 ( grant_idx_q_1_[1] ) , 
    .A3 ( ctmn_1602 ) , .Y ( ctmn_1767 ) ) ;
AND2X1_HVT ctmi_1570 ( .A1 ( phfnn_460 ) , .A2 ( HFSNET_7 ) , .Y ( N10 ) ) ;
OA221X1_HVT ctmi_1860 ( .A1 ( phfnn_462 ) , .A2 ( phfnn_181 ) , 
    .A3 ( phfnn_462 ) , .A4 ( rr_ptr_2_[0] ) , .A5 ( rst_n ) , .Y ( N43 ) ) ;
INVX0_HVT phfnr_buf_940 ( .A ( in_fifo_full[3] ) , .Y ( phfnn_433 ) ) ;
INVX2_HVT phfnr_buf_941 ( .A ( in_fifo_empty[3] ) , .Y ( phfnn_434 ) ) ;
OA221X1_HVT ctmi_1863 ( .A1 ( ctmn_1744 ) , .A2 ( ctmn_1745 ) , 
    .A3 ( ctmn_1744 ) , .A4 ( ctmn_1707 ) , .A5 ( rst_n ) , .Y ( N42 ) ) ;
INVX0_HVT phfnr_buf_942 ( .A ( ctmn_1625 ) , .Y ( phfnn_435 ) ) ;
INVX0_HVT phfnr_buf_959 ( .A ( ctmn_1776 ) , .Y ( phfnn_452 ) ) ;
AO22X1_HVT ctmi_1899 ( .A1 ( HFSNET_8 ) , .A2 ( ctmn_1769 ) , 
    .A3 ( parsed_tgt_2_[2] ) , .A4 ( ctmn_1766 ) , .Y ( N23 ) ) ;
AND2X1_HVT ctmi_1900 ( .A1 ( ctmn_1618 ) , .A2 ( pending_mask_2_[2] ) , 
    .Y ( ctmn_1769 ) ) ;
AO22X1_HVT ctmi_1901 ( .A1 ( HFSNET_8 ) , .A2 ( ctmn_1770 ) , 
    .A3 ( parsed_tgt_2_[3] ) , .A4 ( ctmn_1766 ) , .Y ( N22 ) ) ;
OA21X1_HVT ctmi_1902 ( .A1 ( phfnn_440 ) , .A2 ( HFSNET_2 ) , 
    .A3 ( pending_mask_2_[3] ) , .Y ( ctmn_1770 ) ) ;
AO22X1_HVT ctmi_1903 ( .A1 ( HFSNET_6 ) , .A2 ( ctmn_1772 ) , 
    .A3 ( parsed_tgt_1_[0] ) , .A4 ( ctmn_1774 ) , .Y ( N21 ) ) ;
AO22X1_HVT ctmi_1585 ( .A1 ( state[1] ) , .A2 ( ctmn_1575 ) , 
    .A3 ( HFSNET_0 ) , .A4 ( HFSNET_7 ) , .Y ( N11 ) ) ;
AO221X1_HVT ctmi_1587 ( .A1 ( in_fifo_dout_3_[7] ) , .A2 ( ctmn_1578 ) , 
    .A3 ( in_fifo_dout_1_[7] ) , .A4 ( ctmn_1581 ) , .A5 ( ctmn_1591 ) , 
    .Y ( sp_data_in_0_[7] ) ) ;
AND4X4_HVT ctmi_1588 ( .A1 ( grant_valid_q[0] ) , .A2 ( grant_idx_q_0_[1] ) , 
    .A3 ( grant_idx_q_0_[0] ) , .A4 ( ctmn_1577 ) , .Y ( ctmn_1578 ) ) ;
AND2X1_HVT ctmi_1589 ( .A1 ( phfnn_434 ) , .A2 ( ctmn_1576 ) , 
    .Y ( ctmn_1577 ) ) ;
AND2X2_RVT ctmi_1590 ( .A1 ( HFSNET_0 ) , .A2 ( state[1] ) , 
    .Y ( ctmn_1576 ) ) ;
OAI22X1_HVT ctmi_1925 ( .A1 ( ctmn_1785 ) , .A2 ( ctmn_1780 ) , 
    .A3 ( ctmn_1786 ) , .A4 ( ctmn_1788 ) , .Y ( in_fifo_rd_en[0] ) ) ;
OA21X1_HVT ctmi_1904 ( .A1 ( ctmn_1771 ) , .A2 ( HFSNET_2 ) , 
    .A3 ( pending_mask_1_[0] ) , .Y ( ctmn_1772 ) ) ;
NAND3X0_RVT ctmi_1905 ( .A1 ( grant_valid_q[0] ) , .A2 ( grant_idx_q_0_[0] ) , 
    .A3 ( ctmn_1579 ) , .Y ( ctmn_1771 ) ) ;
SDFFX1_HVT state_reg_1_ ( .D ( N11 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk ) , .Q ( state[1] ) , .QN ( ctmn_1717 ) ) ;
OR4X1_HVT ctmi_1907 ( .A1 ( pending_mask_1_[1] ) , 
    .A2 ( pending_mask_1_[2] ) , .A3 ( pending_mask_1_[0] ) , 
    .A4 ( pending_mask_1_[3] ) , .Y ( ctmn_1773 ) ) ;
AO22X1_HVT ctmi_1908 ( .A1 ( HFSNET_6 ) , .A2 ( ctmn_1776 ) , 
    .A3 ( parsed_tgt_1_[1] ) , .A4 ( ctmn_1774 ) , .Y ( N20 ) ) ;
OA21X1_HVT ctmi_1909 ( .A1 ( ctmn_1775 ) , .A2 ( HFSNET_2 ) , 
    .A3 ( pending_mask_1_[1] ) , .Y ( ctmn_1776 ) ) ;
NAND3X0_HVT ctmi_1910 ( .A1 ( grant_valid_q[1] ) , .A2 ( grant_idx_q_1_[0] ) , 
    .A3 ( ctmn_1600 ) , .Y ( ctmn_1775 ) ) ;
AO22X1_HVT ctmi_1911 ( .A1 ( HFSNET_6 ) , .A2 ( ctmn_1777 ) , 
    .A3 ( parsed_tgt_1_[2] ) , .A4 ( ctmn_1774 ) , .Y ( N19 ) ) ;
OA21X1_HVT ctmi_1912 ( .A1 ( phfnn_438 ) , .A2 ( HFSNET_2 ) , 
    .A3 ( pending_mask_1_[2] ) , .Y ( ctmn_1777 ) ) ;
AO22X1_HVT ctmi_1913 ( .A1 ( HFSNET_6 ) , .A2 ( ctmn_1778 ) , 
    .A3 ( parsed_tgt_1_[3] ) , .A4 ( ctmn_1774 ) , .Y ( N18 ) ) ;
OA21X1_HVT ctmi_1914 ( .A1 ( ctmn_1642 ) , .A2 ( HFSNET_2 ) , 
    .A3 ( pending_mask_1_[3] ) , .Y ( ctmn_1778 ) ) ;
AO22X1_HVT ctmi_1915 ( .A1 ( HFSNET_7 ) , .A2 ( ctmn_1779 ) , 
    .A3 ( parsed_tgt_0_[0] ) , .A4 ( ctmn_1781 ) , .Y ( N17 ) ) ;
OA21X1_HVT ctmi_1916 ( .A1 ( ctmn_1587 ) , .A2 ( HFSNET_2 ) , 
    .A3 ( pending_mask_0_[0] ) , .Y ( ctmn_1779 ) ) ;
NOR4X1_HVT ctmi_1917 ( .A1 ( ctmn_1780 ) , .A2 ( ctmn_1756 ) , 
    .A3 ( HFSNET_3 ) , .A4 ( parsed_drop[0] ) , .Y ( ctmn_1781 ) ) ;
OR4X1_HVT ctmi_1918 ( .A1 ( pending_mask_0_[1] ) , 
    .A2 ( pending_mask_0_[2] ) , .A3 ( pending_mask_0_[0] ) , 
    .A4 ( pending_mask_0_[3] ) , .Y ( ctmn_1780 ) ) ;
AO22X1_HVT ctmi_1919 ( .A1 ( HFSNET_7 ) , .A2 ( ctmn_1782 ) , 
    .A3 ( parsed_tgt_0_[1] ) , .A4 ( ctmn_1781 ) , .Y ( N16 ) ) ;
OAI22X1_HVT ctmi_1935 ( .A1 ( ctmn_1793 ) , .A2 ( ctmn_1765 ) , 
    .A3 ( ctmn_1794 ) , .A4 ( ctmn_1796 ) , .Y ( in_fifo_rd_en[2] ) ) ;
OAI22X1_HVT ctmi_1930 ( .A1 ( ctmn_1773 ) , .A2 ( ctmn_1789 ) , 
    .A3 ( ctmn_1792 ) , .A4 ( ctmn_1772 ) , .Y ( in_fifo_rd_en[1] ) ) ;
NAND4X0_HVT ctmi_1931 ( .A1 ( parsed_drop[1] ) , .A2 ( state[0] ) , 
    .A3 ( phfnn_430 ) , .A4 ( HFSNET_2 ) , .Y ( ctmn_1789 ) ) ;
NAND4X0_HVT ctmi_1936 ( .A1 ( HFSNET_0 ) , .A2 ( parsed_drop[2] ) , 
    .A3 ( in_fifo_empty[2] ) , .A4 ( HFSNET_2 ) , .Y ( ctmn_1793 ) ) ;
NAND4X0_RVT ctmi_1932 ( .A1 ( ctmn_1580 ) , .A2 ( ctmn_1790 ) , 
    .A3 ( phfnn_452 ) , .A4 ( ctmn_1773 ) , .Y ( ctmn_1792 ) ) ;
AOI22X1_HVT ctmi_1933 ( .A1 ( pending_mask_1_[2] ) , .A2 ( phfnn_438 ) , 
    .A3 ( ctmn_1642 ) , .A4 ( pending_mask_1_[3] ) , .Y ( ctmn_1790 ) ) ;
AO21X1_HVT ctmi_1937 ( .A1 ( pending_mask_2_[1] ) , .A2 ( ctmn_1767 ) , 
    .A3 ( ctmn_1769 ) , .Y ( ctmn_1794 ) ) ;
AO221X1_HVT ctmi_1938 ( .A1 ( pending_mask_2_[0] ) , .A2 ( ctmn_1583 ) , 
    .A3 ( phfnn_440 ) , .A4 ( pending_mask_2_[3] ) , .A5 ( ctmn_1795 ) , 
    .Y ( ctmn_1796 ) ) ;
NAND3X0_HVT ctmi_1939 ( .A1 ( ctmn_1576 ) , .A2 ( in_fifo_empty[2] ) , 
    .A3 ( ctmn_1765 ) , .Y ( ctmn_1795 ) ) ;
OAI22X1_HVT ctmi_1940 ( .A1 ( ctmn_1757 ) , .A2 ( ctmn_1797 ) , 
    .A3 ( ctmn_1800 ) , .A4 ( ctmn_1763 ) , .Y ( in_fifo_rd_en[3] ) ) ;
NAND4X0_HVT ctmi_1941 ( .A1 ( HFSNET_0 ) , .A2 ( parsed_drop[3] ) , 
    .A3 ( phfnn_434 ) , .A4 ( HFSNET_2 ) , .Y ( ctmn_1797 ) ) ;
INVX0_HVT phfnr_buf_943 ( .A ( ctmn_1606 ) , .Y ( phfnn_436 ) ) ;
NAND3X0_HVT ctmi_1943 ( .A1 ( ctmn_1577 ) , .A2 ( ctmn_1798 ) , 
    .A3 ( ctmn_1757 ) , .Y ( ctmn_1799 ) ) ;
NAND2X0_HVT ctmi_1944 ( .A1 ( pending_mask_3_[1] ) , .A2 ( ctmn_1759 ) , 
    .Y ( ctmn_1798 ) ) ;
AO221X1_HVT ctmi_1760 ( .A1 ( in_fifo_dout_1_[11] ) , .A2 ( ctmn_1601 ) , 
    .A3 ( ctmn_1607 ) , .A4 ( in_target_0_[3] ) , .A5 ( ctmn_1681 ) , 
    .Y ( sp_target_in_1_[3] ) ) ;
AO221X1_HVT ctmi_1604 ( .A1 ( in_fifo_dout_3_[6] ) , .A2 ( ctmn_1578 ) , 
    .A3 ( in_fifo_dout_1_[6] ) , .A4 ( ctmn_1581 ) , .A5 ( ctmn_1592 ) , 
    .Y ( sp_data_in_0_[6] ) ) ;
AO22X1_HVT ctmi_1761 ( .A1 ( in_fifo_dout_3_[11] ) , .A2 ( ctmn_1599 ) , 
    .A3 ( ctmn_1603 ) , .A4 ( B_NET_1556 ) , .Y ( ctmn_1681 ) ) ;
AO22X1_HVT ctmi_1605 ( .A1 ( in_fifo_dout_2_[6] ) , .A2 ( ctmn_1586 ) , 
    .A3 ( in_fifo_dout_0_[6] ) , .A4 ( ctmn_1590 ) , .Y ( ctmn_1592 ) ) ;
AO221X1_HVT ctmi_1762 ( .A1 ( in_fifo_dout_1_[10] ) , .A2 ( ctmn_1601 ) , 
    .A3 ( ctmn_1607 ) , .A4 ( in_target_0_[2] ) , .A5 ( ctmn_1682 ) , 
    .Y ( sp_target_in_1_[2] ) ) ;
AO221X1_HVT ctmi_1618 ( .A1 ( in_fifo_dout_3_[7] ) , .A2 ( ctmn_1599 ) , 
    .A3 ( in_fifo_dout_1_[7] ) , .A4 ( ctmn_1601 ) , .A5 ( ctmn_1609 ) , 
    .Y ( sp_data_in_1_[7] ) ) ;
AO221X1_HVT ctmi_1606 ( .A1 ( in_fifo_dout_3_[5] ) , .A2 ( ctmn_1578 ) , 
    .A3 ( in_fifo_dout_1_[5] ) , .A4 ( ctmn_1581 ) , .A5 ( ctmn_1593 ) , 
    .Y ( sp_data_in_0_[5] ) ) ;
AO22X1_HVT ctmi_1763 ( .A1 ( in_fifo_dout_3_[10] ) , .A2 ( ctmn_1599 ) , 
    .A3 ( ctmn_1603 ) , .A4 ( B_NET_1557 ) , .Y ( ctmn_1682 ) ) ;
AND4X4_HVT ctmi_1619 ( .A1 ( grant_valid_q[1] ) , .A2 ( grant_idx_q_1_[1] ) , 
    .A3 ( grant_idx_q_1_[0] ) , .A4 ( ctmn_1577 ) , .Y ( ctmn_1599 ) ) ;
AO22X1_HVT ctmi_1607 ( .A1 ( in_fifo_dout_2_[5] ) , .A2 ( ctmn_1586 ) , 
    .A3 ( in_fifo_dout_0_[5] ) , .A4 ( ctmn_1590 ) , .Y ( ctmn_1593 ) ) ;
AO221X1_HVT ctmi_1608 ( .A1 ( in_fifo_dout_3_[4] ) , .A2 ( ctmn_1578 ) , 
    .A3 ( in_fifo_dout_1_[4] ) , .A4 ( ctmn_1581 ) , .A5 ( ctmn_1594 ) , 
    .Y ( sp_data_in_0_[4] ) ) ;
AO22X1_HVT ctmi_1609 ( .A1 ( in_fifo_dout_2_[4] ) , .A2 ( ctmn_1586 ) , 
    .A3 ( in_fifo_dout_0_[4] ) , .A4 ( ctmn_1590 ) , .Y ( ctmn_1594 ) ) ;
AO221X1_HVT ctmi_1610 ( .A1 ( in_fifo_dout_3_[3] ) , .A2 ( ctmn_1578 ) , 
    .A3 ( in_fifo_dout_1_[3] ) , .A4 ( ctmn_1581 ) , .A5 ( ctmn_1595 ) , 
    .Y ( sp_data_in_0_[3] ) ) ;
AO22X1_HVT ctmi_1611 ( .A1 ( in_fifo_dout_2_[3] ) , .A2 ( ctmn_1586 ) , 
    .A3 ( in_fifo_dout_0_[3] ) , .A4 ( ctmn_1590 ) , .Y ( ctmn_1595 ) ) ;
AO221X1_HVT ctmi_1612 ( .A1 ( in_fifo_dout_3_[2] ) , .A2 ( ctmn_1578 ) , 
    .A3 ( in_fifo_dout_1_[2] ) , .A4 ( ctmn_1581 ) , .A5 ( ctmn_1596 ) , 
    .Y ( sp_data_in_0_[2] ) ) ;
AO22X1_HVT ctmi_1613 ( .A1 ( in_fifo_dout_2_[2] ) , .A2 ( ctmn_1586 ) , 
    .A3 ( in_fifo_dout_0_[2] ) , .A4 ( ctmn_1590 ) , .Y ( ctmn_1596 ) ) ;
AO221X1_HVT ctmi_1614 ( .A1 ( in_fifo_dout_3_[1] ) , .A2 ( ctmn_1578 ) , 
    .A3 ( in_fifo_dout_1_[1] ) , .A4 ( ctmn_1581 ) , .A5 ( ctmn_1597 ) , 
    .Y ( sp_data_in_0_[1] ) ) ;
AO22X1_HVT ctmi_1615 ( .A1 ( in_fifo_dout_2_[1] ) , .A2 ( ctmn_1586 ) , 
    .A3 ( in_fifo_dout_0_[1] ) , .A4 ( ctmn_1590 ) , .Y ( ctmn_1597 ) ) ;
AO221X1_HVT ctmi_1616 ( .A1 ( in_fifo_dout_3_[0] ) , .A2 ( ctmn_1578 ) , 
    .A3 ( in_fifo_dout_1_[0] ) , .A4 ( ctmn_1581 ) , .A5 ( ctmn_1598 ) , 
    .Y ( sp_data_in_0_[0] ) ) ;
AO22X1_HVT ctmi_1617 ( .A1 ( in_fifo_dout_0_[0] ) , .A2 ( ctmn_1590 ) , 
    .A3 ( in_fifo_dout_2_[0] ) , .A4 ( ctmn_1586 ) , .Y ( ctmn_1598 ) ) ;
AND4X4_HVT ctmi_1620 ( .A1 ( ctmn_1600 ) , .A2 ( grant_valid_q[1] ) , 
    .A3 ( grant_idx_q_1_[0] ) , .A4 ( ctmn_1580 ) , .Y ( ctmn_1601 ) ) ;
INVX0_HVT phfnr_buf_944 ( .A ( ctmn_1618 ) , .Y ( phfnn_437 ) ) ;
AO22X1_HVT ctmi_1622 ( .A1 ( in_fifo_dout_2_[7] ) , .A2 ( ctmn_1604 ) , 
    .A3 ( in_fifo_dout_0_[7] ) , .A4 ( ctmn_1608 ) , .Y ( ctmn_1609 ) ) ;
AND2X1_HVT ctmi_1623 ( .A1 ( in_fifo_empty[2] ) , .A2 ( ctmn_1603 ) , 
    .Y ( ctmn_1604 ) ) ;
AND4X2_HVT ctmi_1624 ( .A1 ( ctmn_1602 ) , .A2 ( grant_valid_q[1] ) , 
    .A3 ( grant_idx_q_1_[1] ) , .A4 ( ctmn_1576 ) , .Y ( ctmn_1603 ) ) ;
OAI22X1_HVT ctmi_326 ( .A1 ( ctmn_1753 ) , .A2 ( ctmn_1732 ) , 
    .A3 ( phfnn_459 ) , .A4 ( phfnn_154 ) , .Y ( ctmn_1752 ) ) ;
AND2X1_HVT ctmi_1626 ( .A1 ( in_fifo_empty[0] ) , .A2 ( ctmn_1607 ) , 
    .Y ( ctmn_1608 ) ) ;
AND2X2_HVT ctmi_1627 ( .A1 ( ctmn_1606 ) , .A2 ( ctmn_1576 ) , 
    .Y ( ctmn_1607 ) ) ;
INVX0_HVT phfnr_buf_964 ( .A ( phfnn_180 ) , .Y ( phfnn_457 ) ) ;
INVX0_HVT phfnr_buf_945 ( .A ( ctmn_1629 ) , .Y ( phfnn_438 ) ) ;
AO221X1_HVT ctmi_1630 ( .A1 ( in_fifo_dout_3_[6] ) , .A2 ( ctmn_1599 ) , 
    .A3 ( in_fifo_dout_1_[6] ) , .A4 ( ctmn_1601 ) , .A5 ( ctmn_1610 ) , 
    .Y ( sp_data_in_1_[6] ) ) ;
AO22X1_HVT ctmi_1631 ( .A1 ( in_fifo_dout_2_[6] ) , .A2 ( ctmn_1604 ) , 
    .A3 ( in_fifo_dout_0_[6] ) , .A4 ( ctmn_1608 ) , .Y ( ctmn_1610 ) ) ;
AO221X1_HVT ctmi_1632 ( .A1 ( in_fifo_dout_3_[5] ) , .A2 ( ctmn_1599 ) , 
    .A3 ( in_fifo_dout_1_[5] ) , .A4 ( ctmn_1601 ) , .A5 ( ctmn_1611 ) , 
    .Y ( sp_data_in_1_[5] ) ) ;
AO22X1_HVT ctmi_1633 ( .A1 ( in_fifo_dout_2_[5] ) , .A2 ( ctmn_1604 ) , 
    .A3 ( in_fifo_dout_0_[5] ) , .A4 ( ctmn_1608 ) , .Y ( ctmn_1611 ) ) ;
AO221X1_HVT ctmi_1634 ( .A1 ( in_fifo_dout_3_[4] ) , .A2 ( ctmn_1599 ) , 
    .A3 ( in_fifo_dout_1_[4] ) , .A4 ( ctmn_1601 ) , .A5 ( ctmn_1612 ) , 
    .Y ( sp_data_in_1_[4] ) ) ;
AO22X1_HVT ctmi_1635 ( .A1 ( in_fifo_dout_2_[4] ) , .A2 ( ctmn_1604 ) , 
    .A3 ( in_fifo_dout_0_[4] ) , .A4 ( ctmn_1608 ) , .Y ( ctmn_1612 ) ) ;
AO221X1_HVT ctmi_1636 ( .A1 ( in_fifo_dout_3_[3] ) , .A2 ( ctmn_1599 ) , 
    .A3 ( in_fifo_dout_1_[3] ) , .A4 ( ctmn_1601 ) , .A5 ( ctmn_1613 ) , 
    .Y ( sp_data_in_1_[3] ) ) ;
AO22X1_HVT ctmi_1637 ( .A1 ( in_fifo_dout_2_[3] ) , .A2 ( ctmn_1604 ) , 
    .A3 ( in_fifo_dout_0_[3] ) , .A4 ( ctmn_1608 ) , .Y ( ctmn_1613 ) ) ;
AO221X1_HVT ctmi_1638 ( .A1 ( in_fifo_dout_3_[2] ) , .A2 ( ctmn_1599 ) , 
    .A3 ( in_fifo_dout_1_[2] ) , .A4 ( ctmn_1601 ) , .A5 ( ctmn_1614 ) , 
    .Y ( sp_data_in_1_[2] ) ) ;
AO22X1_HVT ctmi_1639 ( .A1 ( in_fifo_dout_2_[2] ) , .A2 ( ctmn_1604 ) , 
    .A3 ( in_fifo_dout_0_[2] ) , .A4 ( ctmn_1608 ) , .Y ( ctmn_1614 ) ) ;
AO221X1_HVT ctmi_1640 ( .A1 ( in_fifo_dout_3_[1] ) , .A2 ( ctmn_1599 ) , 
    .A3 ( in_fifo_dout_1_[1] ) , .A4 ( ctmn_1601 ) , .A5 ( ctmn_1615 ) , 
    .Y ( sp_data_in_1_[1] ) ) ;
AO22X1_HVT ctmi_1641 ( .A1 ( in_fifo_dout_2_[1] ) , .A2 ( ctmn_1604 ) , 
    .A3 ( in_fifo_dout_0_[1] ) , .A4 ( ctmn_1608 ) , .Y ( ctmn_1615 ) ) ;
AO221X1_HVT ctmi_1642 ( .A1 ( in_fifo_dout_3_[0] ) , .A2 ( ctmn_1599 ) , 
    .A3 ( in_fifo_dout_1_[0] ) , .A4 ( ctmn_1601 ) , .A5 ( ctmn_1616 ) , 
    .Y ( sp_data_in_1_[0] ) ) ;
AO22X1_HVT ctmi_1643 ( .A1 ( in_fifo_dout_0_[0] ) , .A2 ( ctmn_1608 ) , 
    .A3 ( in_fifo_dout_2_[0] ) , .A4 ( ctmn_1604 ) , .Y ( ctmn_1616 ) ) ;
AO221X1_HVT ctmi_1644 ( .A1 ( in_fifo_dout_2_[7] ) , .A2 ( ctmn_1620 ) , 
    .A3 ( in_fifo_dout_0_[7] ) , .A4 ( ctmn_1624 ) , .A5 ( ctmn_1631 ) , 
    .Y ( sp_data_in_2_[7] ) ) ;
AND3X2_RVT ctmi_1645 ( .A1 ( in_fifo_empty[2] ) , .A2 ( ctmn_1576 ) , 
    .A3 ( phfnn_437 ) , .Y ( ctmn_1620 ) ) ;
NAND4X0_HVT ctmi_1646 ( .A1 ( state[1] ) , .A2 ( grant_valid_q[2] ) , 
    .A3 ( grant_idx_q_2_[1] ) , .A4 ( ctmn_1617 ) , .Y ( ctmn_1618 ) ) ;
INVX0_HVT phfnr_buf_946 ( .A ( ctmn_1649 ) , .Y ( phfnn_439 ) ) ;
AND2X1_HVT ctmi_1649 ( .A1 ( in_fifo_empty[0] ) , .A2 ( ctmn_1623 ) , 
    .Y ( ctmn_1624 ) ) ;
NOR2X2_HVT ctmi_1650 ( .A1 ( ctmn_1514 ) , .A2 ( ctmn_1622 ) , 
    .Y ( ctmn_1623 ) ) ;
NAND4X0_HVT ctmi_1651 ( .A1 ( state[1] ) , .A2 ( grant_valid_q[2] ) , 
    .A3 ( ctmn_1617 ) , .A4 ( ctmn_1621 ) , .Y ( ctmn_1622 ) ) ;
OAI222X1_HVT ctmi_328 ( .A1 ( ctmn_1724 ) , .A2 ( ctmn_1726 ) , 
    .A3 ( ctmn_1724 ) , .A4 ( ctmn_1520 ) , .A5 ( ctmn_1528 ) , 
    .A6 ( ctmn_1721 ) , .Y ( ctmn_1749 ) ) ;
AO22X1_HVT ctmi_1653 ( .A1 ( in_fifo_dout_3_[7] ) , .A2 ( ctmn_1627 ) , 
    .A3 ( in_fifo_dout_1_[7] ) , .A4 ( ctmn_1630 ) , .Y ( ctmn_1631 ) ) ;
AO221X1_HVT ctmi_1768 ( .A1 ( in_fifo_dout_1_[11] ) , .A2 ( ctmn_1630 ) , 
    .A3 ( in_fifo_dout_3_[11] ) , .A4 ( ctmn_1627 ) , .A5 ( ctmn_1685 ) , 
    .Y ( sp_target_in_2_[3] ) ) ;
AND2X4_HVT ctmi_1654 ( .A1 ( phfnn_435 ) , .A2 ( ctmn_1577 ) , 
    .Y ( ctmn_1627 ) ) ;
AO22X1_HVT ctmi_1769 ( .A1 ( in_fifo_dout_2_[11] ) , .A2 ( ctmn_1620 ) , 
    .A3 ( ctmn_1623 ) , .A4 ( in_target_0_[3] ) , .Y ( ctmn_1685 ) ) ;
NAND4X0_HVT ctmi_1655 ( .A1 ( state[1] ) , .A2 ( grant_valid_q[2] ) , 
    .A3 ( grant_idx_q_2_[0] ) , .A4 ( grant_idx_q_2_[1] ) , .Y ( ctmn_1625 ) ) ;
AO221X1_HVT ctmi_1770 ( .A1 ( in_fifo_dout_1_[10] ) , .A2 ( ctmn_1630 ) , 
    .A3 ( in_fifo_dout_3_[10] ) , .A4 ( ctmn_1627 ) , .A5 ( ctmn_1686 ) , 
    .Y ( sp_target_in_2_[2] ) ) ;
INVX0_HVT phfnr_buf_966 ( .A ( phfnn_182 ) , .Y ( phfnn_459 ) ) ;
AND2X4_HVT ctmi_1657 ( .A1 ( ctmn_1580 ) , .A2 ( ctmn_1629 ) , 
    .Y ( ctmn_1630 ) ) ;
AO22X1_HVT ctmi_1771 ( .A1 ( in_fifo_dout_2_[10] ) , .A2 ( ctmn_1620 ) , 
    .A3 ( ctmn_1623 ) , .A4 ( in_target_0_[2] ) , .Y ( ctmn_1686 ) ) ;
INVX0_HVT phfnr_buf_948 ( .A ( ctmn_1642 ) , .Y ( phfnn_441 ) ) ;
AO221X1_HVT ctmi_1660 ( .A1 ( in_fifo_dout_2_[6] ) , .A2 ( ctmn_1620 ) , 
    .A3 ( in_fifo_dout_0_[6] ) , .A4 ( ctmn_1624 ) , .A5 ( ctmn_1632 ) , 
    .Y ( sp_data_in_2_[6] ) ) ;
AO22X1_HVT ctmi_1661 ( .A1 ( in_fifo_dout_3_[6] ) , .A2 ( ctmn_1627 ) , 
    .A3 ( in_fifo_dout_1_[6] ) , .A4 ( ctmn_1630 ) , .Y ( ctmn_1632 ) ) ;
AO221X1_HVT ctmi_1662 ( .A1 ( in_fifo_dout_2_[5] ) , .A2 ( ctmn_1620 ) , 
    .A3 ( in_fifo_dout_0_[5] ) , .A4 ( ctmn_1624 ) , .A5 ( ctmn_1633 ) , 
    .Y ( sp_data_in_2_[5] ) ) ;
AO22X1_HVT ctmi_1663 ( .A1 ( in_fifo_dout_3_[5] ) , .A2 ( ctmn_1627 ) , 
    .A3 ( in_fifo_dout_1_[5] ) , .A4 ( ctmn_1630 ) , .Y ( ctmn_1633 ) ) ;
AO221X1_HVT ctmi_1664 ( .A1 ( in_fifo_dout_2_[4] ) , .A2 ( ctmn_1620 ) , 
    .A3 ( in_fifo_dout_0_[4] ) , .A4 ( ctmn_1624 ) , .A5 ( ctmn_1634 ) , 
    .Y ( sp_data_in_2_[4] ) ) ;
AO22X1_HVT ctmi_1665 ( .A1 ( in_fifo_dout_3_[4] ) , .A2 ( ctmn_1627 ) , 
    .A3 ( in_fifo_dout_1_[4] ) , .A4 ( ctmn_1630 ) , .Y ( ctmn_1634 ) ) ;
AO221X1_HVT ctmi_1666 ( .A1 ( in_fifo_dout_2_[3] ) , .A2 ( ctmn_1620 ) , 
    .A3 ( in_fifo_dout_0_[3] ) , .A4 ( ctmn_1624 ) , .A5 ( ctmn_1635 ) , 
    .Y ( sp_data_in_2_[3] ) ) ;
AO22X1_HVT ctmi_1667 ( .A1 ( in_fifo_dout_3_[3] ) , .A2 ( ctmn_1627 ) , 
    .A3 ( in_fifo_dout_1_[3] ) , .A4 ( ctmn_1630 ) , .Y ( ctmn_1635 ) ) ;
AO221X1_HVT ctmi_1668 ( .A1 ( in_fifo_dout_2_[2] ) , .A2 ( ctmn_1620 ) , 
    .A3 ( in_fifo_dout_0_[2] ) , .A4 ( ctmn_1624 ) , .A5 ( ctmn_1636 ) , 
    .Y ( sp_data_in_2_[2] ) ) ;
AO22X1_HVT ctmi_1669 ( .A1 ( in_fifo_dout_3_[2] ) , .A2 ( ctmn_1627 ) , 
    .A3 ( in_fifo_dout_1_[2] ) , .A4 ( ctmn_1630 ) , .Y ( ctmn_1636 ) ) ;
AO221X1_HVT ctmi_1670 ( .A1 ( in_fifo_dout_2_[1] ) , .A2 ( ctmn_1620 ) , 
    .A3 ( in_fifo_dout_0_[1] ) , .A4 ( ctmn_1624 ) , .A5 ( ctmn_1637 ) , 
    .Y ( sp_data_in_2_[1] ) ) ;
AO22X1_HVT ctmi_1671 ( .A1 ( in_fifo_dout_3_[1] ) , .A2 ( ctmn_1627 ) , 
    .A3 ( in_fifo_dout_1_[1] ) , .A4 ( ctmn_1630 ) , .Y ( ctmn_1637 ) ) ;
AO221X1_HVT ctmi_1672 ( .A1 ( in_fifo_dout_0_[0] ) , .A2 ( ctmn_1624 ) , 
    .A3 ( in_fifo_dout_2_[0] ) , .A4 ( ctmn_1620 ) , .A5 ( ctmn_1638 ) , 
    .Y ( sp_data_in_2_[0] ) ) ;
AO22X1_HVT ctmi_1673 ( .A1 ( in_fifo_dout_3_[0] ) , .A2 ( ctmn_1627 ) , 
    .A3 ( in_fifo_dout_1_[0] ) , .A4 ( ctmn_1630 ) , .Y ( ctmn_1638 ) ) ;
AO221X1_HVT ctmi_1674 ( .A1 ( in_fifo_dout_3_[7] ) , .A2 ( ctmn_1639 ) , 
    .A3 ( in_fifo_dout_1_[7] ) , .A4 ( ctmn_1644 ) , .A5 ( ctmn_1653 ) , 
    .Y ( sp_data_in_3_[7] ) ) ;
AND4X4_HVT ctmi_1675 ( .A1 ( grant_valid_q[3] ) , .A2 ( grant_idx_q_3_[1] ) , 
    .A3 ( grant_idx_q_3_[0] ) , .A4 ( ctmn_1577 ) , .Y ( ctmn_1639 ) ) ;
AND2X4_HVT ctmi_1676 ( .A1 ( ctmn_1580 ) , .A2 ( phfnn_441 ) , 
    .Y ( ctmn_1644 ) ) ;
OR3X1_HVT ctmi_1677 ( .A1 ( grant_idx_q_3_[1] ) , .A2 ( ctmn_1640 ) , 
    .A3 ( ctmn_1641 ) , .Y ( ctmn_1642 ) ) ;
INVX0_HVT phfnr_buf_965 ( .A ( phfnn_181 ) , .Y ( phfnn_458 ) ) ;
OAI22X1_HVT ctmi_330 ( .A1 ( ctmn_1749 ) , .A2 ( ctmn_1722 ) , 
    .A3 ( phfnn_457 ) , .A4 ( phfnn_155 ) , .Y ( ctmn_1748 ) ) ;
INVX0_HVT phfnr_buf_947 ( .A ( ctmn_1646 ) , .Y ( phfnn_440 ) ) ;
AO22X1_HVT ctmi_1681 ( .A1 ( in_fifo_dout_2_[7] ) , .A2 ( ctmn_1648 ) , 
    .A3 ( in_fifo_dout_0_[7] ) , .A4 ( ctmn_1652 ) , .Y ( ctmn_1653 ) ) ;
AND2X1_HVT ctmi_1682 ( .A1 ( in_fifo_empty[2] ) , .A2 ( ctmn_1647 ) , 
    .Y ( ctmn_1648 ) ) ;
AND2X2_HVT ctmi_1683 ( .A1 ( ctmn_1576 ) , .A2 ( ctmn_1646 ) , 
    .Y ( ctmn_1647 ) ) ;
INVX0_HVT phfnr_buf_949 ( .A ( ctmn_1583 ) , .Y ( phfnn_442 ) ) ;
INVX0_HVT phfnr_buf_950 ( .A ( ctmn_1587 ) , .Y ( phfnn_443 ) ) ;
AND2X2_HVT ctmi_1686 ( .A1 ( in_fifo_empty[0] ) , .A2 ( ctmn_1651 ) , 
    .Y ( ctmn_1652 ) ) ;
AND2X2_HVT ctmi_1687 ( .A1 ( ctmn_1576 ) , .A2 ( phfnn_439 ) , 
    .Y ( ctmn_1651 ) ) ;
OR3X1_HVT ctmi_1688 ( .A1 ( grant_idx_q_3_[0] ) , .A2 ( grant_idx_q_3_[1] ) , 
    .A3 ( ctmn_1640 ) , .Y ( ctmn_1649 ) ) ;
INVX0_HVT phfnr_buf_951 ( .A ( ctmn_1519 ) , .Y ( phfnn_444 ) ) ;
AO221X1_HVT ctmi_1690 ( .A1 ( in_fifo_dout_3_[6] ) , .A2 ( ctmn_1639 ) , 
    .A3 ( in_fifo_dout_1_[6] ) , .A4 ( ctmn_1644 ) , .A5 ( ctmn_1654 ) , 
    .Y ( sp_data_in_3_[6] ) ) ;
AO22X1_HVT ctmi_1691 ( .A1 ( in_fifo_dout_2_[6] ) , .A2 ( ctmn_1648 ) , 
    .A3 ( in_fifo_dout_0_[6] ) , .A4 ( ctmn_1652 ) , .Y ( ctmn_1654 ) ) ;
AO221X1_HVT ctmi_1692 ( .A1 ( in_fifo_dout_3_[5] ) , .A2 ( ctmn_1639 ) , 
    .A3 ( in_fifo_dout_1_[5] ) , .A4 ( ctmn_1644 ) , .A5 ( ctmn_1655 ) , 
    .Y ( sp_data_in_3_[5] ) ) ;
AO22X1_HVT ctmi_1693 ( .A1 ( in_fifo_dout_2_[5] ) , .A2 ( ctmn_1648 ) , 
    .A3 ( in_fifo_dout_0_[5] ) , .A4 ( ctmn_1652 ) , .Y ( ctmn_1655 ) ) ;
AO221X1_HVT ctmi_1694 ( .A1 ( in_fifo_dout_3_[4] ) , .A2 ( ctmn_1639 ) , 
    .A3 ( in_fifo_dout_1_[4] ) , .A4 ( ctmn_1644 ) , .A5 ( ctmn_1656 ) , 
    .Y ( sp_data_in_3_[4] ) ) ;
AO22X1_HVT ctmi_1695 ( .A1 ( in_fifo_dout_2_[4] ) , .A2 ( ctmn_1648 ) , 
    .A3 ( in_fifo_dout_0_[4] ) , .A4 ( ctmn_1652 ) , .Y ( ctmn_1656 ) ) ;
AO221X1_HVT ctmi_1696 ( .A1 ( in_fifo_dout_3_[3] ) , .A2 ( ctmn_1639 ) , 
    .A3 ( in_fifo_dout_1_[3] ) , .A4 ( ctmn_1644 ) , .A5 ( ctmn_1657 ) , 
    .Y ( sp_data_in_3_[3] ) ) ;
AO22X1_HVT ctmi_1697 ( .A1 ( in_fifo_dout_2_[3] ) , .A2 ( ctmn_1648 ) , 
    .A3 ( in_fifo_dout_0_[3] ) , .A4 ( ctmn_1652 ) , .Y ( ctmn_1657 ) ) ;
AO221X1_HVT ctmi_1698 ( .A1 ( in_fifo_dout_3_[2] ) , .A2 ( ctmn_1639 ) , 
    .A3 ( in_fifo_dout_1_[2] ) , .A4 ( ctmn_1644 ) , .A5 ( ctmn_1658 ) , 
    .Y ( sp_data_in_3_[2] ) ) ;
AO22X1_HVT ctmi_1699 ( .A1 ( in_fifo_dout_2_[2] ) , .A2 ( ctmn_1648 ) , 
    .A3 ( in_fifo_dout_0_[2] ) , .A4 ( ctmn_1652 ) , .Y ( ctmn_1658 ) ) ;
AO221X1_HVT ctmi_1700 ( .A1 ( in_fifo_dout_3_[1] ) , .A2 ( ctmn_1639 ) , 
    .A3 ( in_fifo_dout_1_[1] ) , .A4 ( ctmn_1644 ) , .A5 ( ctmn_1659 ) , 
    .Y ( sp_data_in_3_[1] ) ) ;
AO22X1_HVT ctmi_1701 ( .A1 ( in_fifo_dout_2_[1] ) , .A2 ( ctmn_1648 ) , 
    .A3 ( in_fifo_dout_0_[1] ) , .A4 ( ctmn_1652 ) , .Y ( ctmn_1659 ) ) ;
AO221X1_HVT ctmi_1702 ( .A1 ( in_fifo_dout_3_[0] ) , .A2 ( ctmn_1639 ) , 
    .A3 ( in_fifo_dout_1_[0] ) , .A4 ( ctmn_1644 ) , .A5 ( ctmn_1660 ) , 
    .Y ( sp_data_in_3_[0] ) ) ;
AO22X1_HVT ctmi_1703 ( .A1 ( in_fifo_dout_0_[0] ) , .A2 ( ctmn_1652 ) , 
    .A3 ( in_fifo_dout_2_[0] ) , .A4 ( ctmn_1648 ) , .Y ( ctmn_1660 ) ) ;
AO221X1_HVT ctmi_1776 ( .A1 ( in_fifo_dout_1_[11] ) , .A2 ( ctmn_1644 ) , 
    .A3 ( ctmn_1651 ) , .A4 ( in_target_0_[3] ) , .A5 ( ctmn_1689 ) , 
    .Y ( sp_target_in_3_[3] ) ) ;
AND2X2_HVT ctmi_1704 ( .A1 ( in_fifo_empty[0] ) , 
    .A2 ( in_fifo_dout_0_[15] ) , .Y ( in_source_0_[3] ) ) ;
AO22X1_HVT ctmi_1777 ( .A1 ( in_fifo_dout_3_[11] ) , .A2 ( ctmn_1639 ) , 
    .A3 ( ctmn_1647 ) , .A4 ( B_NET_1556 ) , .Y ( ctmn_1689 ) ) ;
AND2X1_HVT ctmi_1705 ( .A1 ( in_fifo_empty[2] ) , 
    .A2 ( in_fifo_dout_2_[15] ) , .Y ( B_NET_1560 ) ) ;
AO221X1_HVT ctmi_1706 ( .A1 ( in_fifo_dout_1_[15] ) , .A2 ( ctmn_1581 ) , 
    .A3 ( ctmn_1589 ) , .A4 ( in_source_0_[3] ) , .A5 ( ctmn_1661 ) , 
    .Y ( sp_source_in_0_[3] ) ) ;
AO221X1_HVT ctmi_1778 ( .A1 ( in_fifo_dout_1_[10] ) , .A2 ( ctmn_1644 ) , 
    .A3 ( ctmn_1651 ) , .A4 ( in_target_0_[2] ) , .A5 ( ctmn_1690 ) , 
    .Y ( sp_target_in_3_[2] ) ) ;
AO22X1_HVT ctmi_1707 ( .A1 ( in_fifo_dout_3_[15] ) , .A2 ( ctmn_1578 ) , 
    .A3 ( ctmn_1585 ) , .A4 ( B_NET_1560 ) , .Y ( ctmn_1661 ) ) ;
AO22X1_HVT ctmi_1779 ( .A1 ( in_fifo_dout_3_[10] ) , .A2 ( ctmn_1639 ) , 
    .A3 ( ctmn_1647 ) , .A4 ( B_NET_1557 ) , .Y ( ctmn_1690 ) ) ;
AND2X2_HVT ctmi_1708 ( .A1 ( in_fifo_empty[0] ) , 
    .A2 ( in_fifo_dout_0_[14] ) , .Y ( in_source_0_[2] ) ) ;
AND2X1_HVT ctmi_1709 ( .A1 ( in_fifo_empty[2] ) , 
    .A2 ( in_fifo_dout_2_[14] ) , .Y ( B_NET_1561 ) ) ;
AO221X1_HVT ctmi_1710 ( .A1 ( in_fifo_dout_1_[14] ) , .A2 ( ctmn_1581 ) , 
    .A3 ( ctmn_1589 ) , .A4 ( in_source_0_[2] ) , .A5 ( ctmn_1662 ) , 
    .Y ( sp_source_in_0_[2] ) ) ;
AO22X1_HVT ctmi_1711 ( .A1 ( in_fifo_dout_3_[14] ) , .A2 ( ctmn_1578 ) , 
    .A3 ( ctmn_1585 ) , .A4 ( B_NET_1561 ) , .Y ( ctmn_1662 ) ) ;
AND2X2_HVT ctmi_1712 ( .A1 ( in_fifo_empty[0] ) , 
    .A2 ( in_fifo_dout_0_[13] ) , .Y ( in_source_0_[1] ) ) ;
AND2X1_HVT ctmi_1713 ( .A1 ( in_fifo_empty[2] ) , 
    .A2 ( in_fifo_dout_2_[13] ) , .Y ( B_NET_1562 ) ) ;
AO221X1_HVT ctmi_1714 ( .A1 ( in_fifo_dout_1_[13] ) , .A2 ( ctmn_1581 ) , 
    .A3 ( ctmn_1589 ) , .A4 ( in_source_0_[1] ) , .A5 ( ctmn_1663 ) , 
    .Y ( sp_source_in_0_[1] ) ) ;
AO22X1_HVT ctmi_1715 ( .A1 ( in_fifo_dout_3_[13] ) , .A2 ( ctmn_1578 ) , 
    .A3 ( ctmn_1585 ) , .A4 ( B_NET_1562 ) , .Y ( ctmn_1663 ) ) ;
AND2X1_HVT ctmi_1716 ( .A1 ( in_fifo_empty[0] ) , 
    .A2 ( in_fifo_dout_0_[12] ) , .Y ( in_source_0_[0] ) ) ;
AND2X1_HVT ctmi_1717 ( .A1 ( in_fifo_empty[2] ) , 
    .A2 ( in_fifo_dout_2_[12] ) , .Y ( B_NET_1563 ) ) ;
AO221X1_HVT ctmi_1718 ( .A1 ( in_fifo_dout_1_[12] ) , .A2 ( ctmn_1581 ) , 
    .A3 ( ctmn_1589 ) , .A4 ( in_source_0_[0] ) , .A5 ( ctmn_1664 ) , 
    .Y ( sp_source_in_0_[0] ) ) ;
AO22X1_HVT ctmi_1719 ( .A1 ( in_fifo_dout_3_[12] ) , .A2 ( ctmn_1578 ) , 
    .A3 ( ctmn_1585 ) , .A4 ( B_NET_1563 ) , .Y ( ctmn_1664 ) ) ;
AO221X1_HVT ctmi_1720 ( .A1 ( in_fifo_dout_1_[15] ) , .A2 ( ctmn_1601 ) , 
    .A3 ( ctmn_1607 ) , .A4 ( in_source_0_[3] ) , .A5 ( ctmn_1665 ) , 
    .Y ( sp_source_in_1_[3] ) ) ;
AO22X1_HVT ctmi_1721 ( .A1 ( in_fifo_dout_3_[15] ) , .A2 ( ctmn_1599 ) , 
    .A3 ( ctmn_1603 ) , .A4 ( B_NET_1560 ) , .Y ( ctmn_1665 ) ) ;
AO221X1_HVT ctmi_1722 ( .A1 ( in_fifo_dout_1_[14] ) , .A2 ( ctmn_1601 ) , 
    .A3 ( ctmn_1607 ) , .A4 ( in_source_0_[2] ) , .A5 ( ctmn_1666 ) , 
    .Y ( sp_source_in_1_[2] ) ) ;
AO22X1_HVT ctmi_1723 ( .A1 ( in_fifo_dout_3_[14] ) , .A2 ( ctmn_1599 ) , 
    .A3 ( ctmn_1603 ) , .A4 ( B_NET_1561 ) , .Y ( ctmn_1666 ) ) ;
AO221X1_HVT ctmi_1724 ( .A1 ( in_fifo_dout_1_[13] ) , .A2 ( ctmn_1601 ) , 
    .A3 ( ctmn_1607 ) , .A4 ( in_source_0_[1] ) , .A5 ( ctmn_1667 ) , 
    .Y ( sp_source_in_1_[1] ) ) ;
AO22X1_HVT ctmi_1725 ( .A1 ( in_fifo_dout_3_[13] ) , .A2 ( ctmn_1599 ) , 
    .A3 ( ctmn_1603 ) , .A4 ( B_NET_1562 ) , .Y ( ctmn_1667 ) ) ;
AO221X1_HVT ctmi_1726 ( .A1 ( in_fifo_dout_1_[12] ) , .A2 ( ctmn_1601 ) , 
    .A3 ( ctmn_1607 ) , .A4 ( in_source_0_[0] ) , .A5 ( ctmn_1668 ) , 
    .Y ( sp_source_in_1_[0] ) ) ;
AO22X1_HVT ctmi_1727 ( .A1 ( in_fifo_dout_3_[12] ) , .A2 ( ctmn_1599 ) , 
    .A3 ( ctmn_1603 ) , .A4 ( B_NET_1563 ) , .Y ( ctmn_1668 ) ) ;
AO221X1_HVT ctmi_1728 ( .A1 ( in_fifo_dout_1_[15] ) , .A2 ( ctmn_1630 ) , 
    .A3 ( in_fifo_dout_3_[15] ) , .A4 ( ctmn_1627 ) , .A5 ( ctmn_1669 ) , 
    .Y ( sp_source_in_2_[3] ) ) ;
AO22X1_HVT ctmi_1729 ( .A1 ( in_fifo_dout_2_[15] ) , .A2 ( ctmn_1620 ) , 
    .A3 ( ctmn_1623 ) , .A4 ( in_source_0_[3] ) , .Y ( ctmn_1669 ) ) ;
AO221X1_HVT ctmi_1730 ( .A1 ( in_fifo_dout_1_[14] ) , .A2 ( ctmn_1630 ) , 
    .A3 ( in_fifo_dout_3_[14] ) , .A4 ( ctmn_1627 ) , .A5 ( ctmn_1670 ) , 
    .Y ( sp_source_in_2_[2] ) ) ;
AO22X1_HVT ctmi_1731 ( .A1 ( in_fifo_dout_2_[14] ) , .A2 ( ctmn_1620 ) , 
    .A3 ( ctmn_1623 ) , .A4 ( in_source_0_[2] ) , .Y ( ctmn_1670 ) ) ;
AO221X1_HVT ctmi_1732 ( .A1 ( in_fifo_dout_1_[13] ) , .A2 ( ctmn_1630 ) , 
    .A3 ( in_fifo_dout_3_[13] ) , .A4 ( ctmn_1627 ) , .A5 ( ctmn_1671 ) , 
    .Y ( sp_source_in_2_[1] ) ) ;
AO22X1_HVT ctmi_1733 ( .A1 ( in_fifo_dout_2_[13] ) , .A2 ( ctmn_1620 ) , 
    .A3 ( ctmn_1623 ) , .A4 ( in_source_0_[1] ) , .Y ( ctmn_1671 ) ) ;
AO221X1_HVT ctmi_1734 ( .A1 ( in_fifo_dout_1_[12] ) , .A2 ( ctmn_1630 ) , 
    .A3 ( in_fifo_dout_3_[12] ) , .A4 ( ctmn_1627 ) , .A5 ( ctmn_1672 ) , 
    .Y ( sp_source_in_2_[0] ) ) ;
AO22X1_HVT ctmi_1735 ( .A1 ( in_fifo_dout_2_[12] ) , .A2 ( ctmn_1620 ) , 
    .A3 ( ctmn_1623 ) , .A4 ( in_source_0_[0] ) , .Y ( ctmn_1672 ) ) ;
AO221X1_HVT ctmi_1736 ( .A1 ( in_fifo_dout_1_[15] ) , .A2 ( ctmn_1644 ) , 
    .A3 ( ctmn_1651 ) , .A4 ( in_source_0_[3] ) , .A5 ( ctmn_1673 ) , 
    .Y ( sp_source_in_3_[3] ) ) ;
AO22X1_HVT ctmi_1737 ( .A1 ( in_fifo_dout_3_[15] ) , .A2 ( ctmn_1639 ) , 
    .A3 ( ctmn_1647 ) , .A4 ( B_NET_1560 ) , .Y ( ctmn_1673 ) ) ;
AO221X1_HVT ctmi_1738 ( .A1 ( in_fifo_dout_1_[14] ) , .A2 ( ctmn_1644 ) , 
    .A3 ( ctmn_1651 ) , .A4 ( in_source_0_[2] ) , .A5 ( ctmn_1674 ) , 
    .Y ( sp_source_in_3_[2] ) ) ;
AO22X1_HVT ctmi_1739 ( .A1 ( in_fifo_dout_3_[14] ) , .A2 ( ctmn_1639 ) , 
    .A3 ( ctmn_1647 ) , .A4 ( B_NET_1561 ) , .Y ( ctmn_1674 ) ) ;
AO221X1_HVT ctmi_1740 ( .A1 ( in_fifo_dout_1_[13] ) , .A2 ( ctmn_1644 ) , 
    .A3 ( ctmn_1651 ) , .A4 ( in_source_0_[1] ) , .A5 ( ctmn_1675 ) , 
    .Y ( sp_source_in_3_[1] ) ) ;
AO22X1_HVT ctmi_1741 ( .A1 ( in_fifo_dout_3_[13] ) , .A2 ( ctmn_1639 ) , 
    .A3 ( ctmn_1647 ) , .A4 ( B_NET_1562 ) , .Y ( ctmn_1675 ) ) ;
AO221X1_HVT ctmi_1742 ( .A1 ( in_fifo_dout_1_[12] ) , .A2 ( ctmn_1644 ) , 
    .A3 ( ctmn_1651 ) , .A4 ( in_source_0_[0] ) , .A5 ( ctmn_1676 ) , 
    .Y ( sp_source_in_3_[0] ) ) ;
AO22X1_HVT ctmi_1743 ( .A1 ( in_fifo_dout_3_[12] ) , .A2 ( ctmn_1639 ) , 
    .A3 ( ctmn_1647 ) , .A4 ( B_NET_1563 ) , .Y ( ctmn_1676 ) ) ;
AND2X2_HVT ctmi_1744 ( .A1 ( in_fifo_empty[0] ) , 
    .A2 ( in_fifo_dout_0_[11] ) , .Y ( in_target_0_[3] ) ) ;
AND2X1_HVT ctmi_1784 ( .A1 ( grant_valid_q[0] ) , .A2 ( ctmn_1576 ) , 
    .Y ( sp_valid_in[0] ) ) ;
AND2X2_HVT ctmi_1745 ( .A1 ( in_fifo_empty[2] ) , 
    .A2 ( in_fifo_dout_2_[11] ) , .Y ( B_NET_1556 ) ) ;
AND2X1_HVT ctmi_1785 ( .A1 ( grant_valid_q[1] ) , .A2 ( ctmn_1576 ) , 
    .Y ( sp_valid_in[1] ) ) ;
AO221X1_HVT ctmi_1746 ( .A1 ( in_fifo_dout_1_[11] ) , .A2 ( ctmn_1581 ) , 
    .A3 ( ctmn_1589 ) , .A4 ( in_target_0_[3] ) , .A5 ( ctmn_1677 ) , 
    .Y ( sp_target_in_0_[3] ) ) ;
AND2X1_HVT ctmi_1786 ( .A1 ( grant_valid_q[2] ) , .A2 ( ctmn_1576 ) , 
    .Y ( sp_valid_in[2] ) ) ;
AO22X1_HVT ctmi_1747 ( .A1 ( in_fifo_dout_3_[11] ) , .A2 ( ctmn_1578 ) , 
    .A3 ( ctmn_1585 ) , .A4 ( B_NET_1556 ) , .Y ( ctmn_1677 ) ) ;
AND2X2_HVT ctmi_1748 ( .A1 ( in_fifo_empty[0] ) , 
    .A2 ( in_fifo_dout_0_[10] ) , .Y ( in_target_0_[2] ) ) ;
AND2X1_HVT ctmi_1787 ( .A1 ( grant_valid_q[3] ) , .A2 ( ctmn_1576 ) , 
    .Y ( sp_valid_in[3] ) ) ;
AND2X2_HVT ctmi_1749 ( .A1 ( in_fifo_empty[2] ) , 
    .A2 ( in_fifo_dout_2_[10] ) , .Y ( B_NET_1557 ) ) ;
AO221X1_HVT ctmi_1750 ( .A1 ( in_fifo_dout_1_[10] ) , .A2 ( ctmn_1581 ) , 
    .A3 ( ctmn_1589 ) , .A4 ( in_target_0_[2] ) , .A5 ( ctmn_1678 ) , 
    .Y ( sp_target_in_0_[2] ) ) ;
AO22X1_HVT ctmi_1751 ( .A1 ( in_fifo_dout_3_[10] ) , .A2 ( ctmn_1578 ) , 
    .A3 ( ctmn_1585 ) , .A4 ( B_NET_1557 ) , .Y ( ctmn_1678 ) ) ;
AND2X2_HVT ctmi_1752 ( .A1 ( in_fifo_empty[0] ) , .A2 ( in_fifo_dout_0_[9] ) , 
    .Y ( in_target_0_[1] ) ) ;
AND2X2_HVT ctmi_1753 ( .A1 ( in_fifo_empty[2] ) , .A2 ( in_fifo_dout_2_[9] ) , 
    .Y ( B_NET_1558 ) ) ;
AO221X1_HVT ctmi_1754 ( .A1 ( in_fifo_dout_1_[9] ) , .A2 ( ctmn_1581 ) , 
    .A3 ( ctmn_1589 ) , .A4 ( in_target_0_[1] ) , .A5 ( ctmn_1679 ) , 
    .Y ( sp_target_in_0_[1] ) ) ;
AO22X1_HVT ctmi_1755 ( .A1 ( in_fifo_dout_3_[9] ) , .A2 ( ctmn_1578 ) , 
    .A3 ( ctmn_1585 ) , .A4 ( B_NET_1558 ) , .Y ( ctmn_1679 ) ) ;
AND2X2_HVT ctmi_1756 ( .A1 ( in_fifo_empty[0] ) , .A2 ( in_fifo_dout_0_[8] ) , 
    .Y ( in_target_0_[0] ) ) ;
NBUFFX4_HVT HFSBUF_748_1049 ( .A ( ctmn_1717 ) , .Y ( HFSNET_2 ) ) ;
AO221X1_HVT ctmi_1758 ( .A1 ( in_fifo_dout_1_[8] ) , .A2 ( ctmn_1581 ) , 
    .A3 ( ctmn_1589 ) , .A4 ( in_target_0_[0] ) , .A5 ( ctmn_1680 ) , 
    .Y ( sp_target_in_0_[0] ) ) ;
AO22X1_HVT ctmi_1759 ( .A1 ( in_fifo_dout_3_[8] ) , .A2 ( ctmn_1578 ) , 
    .A3 ( ctmn_1585 ) , .A4 ( HFSNET_1 ) , .Y ( ctmn_1680 ) ) ;
AO221X1_HVT ctmi_1764 ( .A1 ( in_fifo_dout_1_[9] ) , .A2 ( ctmn_1601 ) , 
    .A3 ( ctmn_1607 ) , .A4 ( in_target_0_[1] ) , .A5 ( ctmn_1683 ) , 
    .Y ( sp_target_in_1_[1] ) ) ;
AO22X1_HVT ctmi_1765 ( .A1 ( in_fifo_dout_3_[9] ) , .A2 ( ctmn_1599 ) , 
    .A3 ( ctmn_1603 ) , .A4 ( B_NET_1558 ) , .Y ( ctmn_1683 ) ) ;
AO221X1_HVT ctmi_1766 ( .A1 ( in_fifo_dout_1_[8] ) , .A2 ( ctmn_1601 ) , 
    .A3 ( ctmn_1607 ) , .A4 ( in_target_0_[0] ) , .A5 ( ctmn_1684 ) , 
    .Y ( sp_target_in_1_[0] ) ) ;
AO22X1_HVT ctmi_1767 ( .A1 ( in_fifo_dout_3_[8] ) , .A2 ( ctmn_1599 ) , 
    .A3 ( ctmn_1603 ) , .A4 ( HFSNET_1 ) , .Y ( ctmn_1684 ) ) ;
AO221X1_HVT ctmi_1772 ( .A1 ( in_fifo_dout_1_[9] ) , .A2 ( ctmn_1630 ) , 
    .A3 ( in_fifo_dout_3_[9] ) , .A4 ( ctmn_1627 ) , .A5 ( ctmn_1687 ) , 
    .Y ( sp_target_in_2_[1] ) ) ;
AO22X1_HVT ctmi_1773 ( .A1 ( in_fifo_dout_2_[9] ) , .A2 ( ctmn_1620 ) , 
    .A3 ( ctmn_1623 ) , .A4 ( in_target_0_[1] ) , .Y ( ctmn_1687 ) ) ;
AO221X1_HVT ctmi_1774 ( .A1 ( in_fifo_dout_1_[8] ) , .A2 ( ctmn_1630 ) , 
    .A3 ( in_fifo_dout_3_[8] ) , .A4 ( ctmn_1627 ) , .A5 ( ctmn_1688 ) , 
    .Y ( sp_target_in_2_[0] ) ) ;
AO22X1_HVT ctmi_1775 ( .A1 ( in_fifo_dout_2_[8] ) , .A2 ( ctmn_1620 ) , 
    .A3 ( ctmn_1623 ) , .A4 ( in_target_0_[0] ) , .Y ( ctmn_1688 ) ) ;
AO221X1_HVT ctmi_1780 ( .A1 ( in_fifo_dout_1_[9] ) , .A2 ( ctmn_1644 ) , 
    .A3 ( ctmn_1651 ) , .A4 ( in_target_0_[1] ) , .A5 ( ctmn_1691 ) , 
    .Y ( sp_target_in_3_[1] ) ) ;
AO22X1_HVT ctmi_1781 ( .A1 ( in_fifo_dout_3_[9] ) , .A2 ( ctmn_1639 ) , 
    .A3 ( ctmn_1647 ) , .A4 ( B_NET_1558 ) , .Y ( ctmn_1691 ) ) ;
AO221X1_HVT ctmi_1782 ( .A1 ( in_fifo_dout_1_[8] ) , .A2 ( ctmn_1644 ) , 
    .A3 ( ctmn_1651 ) , .A4 ( in_target_0_[0] ) , .A5 ( ctmn_1692 ) , 
    .Y ( sp_target_in_3_[0] ) ) ;
AO22X1_HVT ctmi_1783 ( .A1 ( in_fifo_dout_3_[8] ) , .A2 ( ctmn_1639 ) , 
    .A3 ( ctmn_1647 ) , .A4 ( HFSNET_1 ) , .Y ( ctmn_1692 ) ) ;
INVX0_HVT phfnr_buf_963 ( .A ( ctmn_1567 ) , .Y ( phfnn_456 ) ) ;
AO22X1_HVT ctmi_1789 ( .A1 ( ctmn_1561 ) , .A2 ( ctmn_1695 ) , 
    .A3 ( rr_ptr_3_[0] ) , .A4 ( ctmn_1696 ) , .Y ( ctmn_1697 ) ) ;
AO22X1_HVT ctmi_1790 ( .A1 ( ctmn_1564 ) , .A2 ( ctmn_1567 ) , 
    .A3 ( ctmn_1693 ) , .A4 ( ctmn_1694 ) , .Y ( ctmn_1695 ) ) ;
MUX21X1_HVT ctmi_1791 ( .A1 ( ctmn_1564 ) , .A2 ( ctmn_1567 ) , 
    .S0 ( rr_ptr_3_[1] ) , .Y ( ctmn_1693 ) ) ;
MUX41X1_HVT ctmi_1792 ( .A1 ( ctmn_1572 ) , .A3 ( ctmn_1570 ) , 
    .A2 ( ctmn_1570 ) , .A4 ( ctmn_1572 ) , .S0 ( rr_ptr_3_[0] ) , 
    .S1 ( rr_ptr_3_[1] ) , .Y ( ctmn_1694 ) ) ;
NAND2X0_HVT ctmi_1793 ( .A1 ( ctmn_1573 ) , .A2 ( ctmn_1695 ) , 
    .Y ( ctmn_1696 ) ) ;
OAI222X1_HVT ctmi_332 ( .A1 ( ctmn_1709 ) , .A2 ( ctmn_1711 ) , 
    .A3 ( ctmn_1709 ) , .A4 ( ctmn_1536 ) , .A5 ( ctmn_1542 ) , 
    .A6 ( ctmn_1706 ) , .Y ( ctmn_1745 ) ) ;
OA221X1_HVT ctmi_1796 ( .A1 ( phfnn_456 ) , .A2 ( ctmn_1561 ) , 
    .A3 ( phfnn_456 ) , .A4 ( ctmn_1694 ) , .A5 ( rr_ptr_3_[1] ) , 
    .Y ( ctmn_1699 ) ) ;
INVX0_HVT phfnr_buf_952 ( .A ( ctmn_1535 ) , .Y ( phfnn_445 ) ) ;
INVX0_HVT ctmTdsLR_1_1071 ( .A ( ctmn_1531 ) , .Y ( tmp_net533 ) ) ;
AND3X1_HVT ctmTdsLR_2_1072 ( .A1 ( tmp_net533 ) , .A2 ( ctmn_1520 ) , 
    .A3 ( ctmn_1525 ) , .Y ( phfnn_180 ) ) ;
INVX0_HVT phfnr_buf_961 ( .A ( ctmn_1539 ) , .Y ( phfnn_454 ) ) ;
AO22X1_HVT ctmi_1801 ( .A1 ( ctmn_1533 ) , .A2 ( ctmn_1705 ) , 
    .A3 ( rr_ptr_2_[0] ) , .A4 ( ctmn_1706 ) , .Y ( ctmn_1707 ) ) ;
AO22X1_HVT ctmi_1802 ( .A1 ( ctmn_1536 ) , .A2 ( ctmn_1539 ) , 
    .A3 ( ctmn_1703 ) , .A4 ( ctmn_1704 ) , .Y ( ctmn_1705 ) ) ;
MUX21X1_HVT ctmi_1803 ( .A1 ( ctmn_1536 ) , .A2 ( ctmn_1539 ) , 
    .S0 ( rr_ptr_2_[1] ) , .Y ( ctmn_1703 ) ) ;
MUX41X1_HVT ctmi_1804 ( .A1 ( ctmn_1544 ) , .A3 ( ctmn_1542 ) , 
    .A2 ( ctmn_1542 ) , .A4 ( ctmn_1544 ) , .S0 ( rr_ptr_2_[0] ) , 
    .S1 ( rr_ptr_2_[1] ) , .Y ( ctmn_1704 ) ) ;
NAND2X0_HVT ctmi_1805 ( .A1 ( ctmn_1545 ) , .A2 ( ctmn_1705 ) , 
    .Y ( ctmn_1706 ) ) ;
OAI22X1_HVT ctmi_334 ( .A1 ( ctmn_1745 ) , .A2 ( ctmn_1707 ) , 
    .A3 ( phfnn_458 ) , .A4 ( phfnn_156 ) , .Y ( ctmn_1744 ) ) ;
INVX0_HVT phfnr_buf_953 ( .A ( ctmn_1549 ) , .Y ( phfnn_446 ) ) ;
OA221X1_HVT ctmi_1808 ( .A1 ( phfnn_454 ) , .A2 ( ctmn_1533 ) , 
    .A3 ( phfnn_454 ) , .A4 ( ctmn_1704 ) , .A5 ( rr_ptr_2_[1] ) , 
    .Y ( ctmn_1709 ) ) ;
INVX0_HVT phfnr_buf_954 ( .A ( ctmn_1563 ) , .Y ( phfnn_447 ) ) ;
INVX0_HVT ctmTdsLR_1_1073 ( .A ( ctmn_1559 ) , .Y ( tmp_net534 ) ) ;
AND3X1_HVT ctmTdsLR_2_1074 ( .A1 ( tmp_net534 ) , .A2 ( ctmn_1550 ) , 
    .A3 ( ctmn_1553 ) , .Y ( phfnn_182 ) ) ;
AND2X1_HVT ctmi_1812 ( .A1 ( phfnn_427 ) , .A2 ( port0_valid_in ) , 
    .Y ( in_fifo_wr_en[0] ) ) ;
INVX0_HVT phfnr_buf_955 ( .A ( ctmn_1524 ) , .Y ( phfnn_448 ) ) ;
AND2X1_HVT ctmi_1814 ( .A1 ( phfnn_429 ) , .A2 ( port1_valid_in ) , 
    .Y ( in_fifo_wr_en[1] ) ) ;
INVX0_HVT phfnr_buf_956 ( .A ( ctmn_1538 ) , .Y ( phfnn_449 ) ) ;
AND2X1_HVT ctmi_1816 ( .A1 ( phfnn_431 ) , .A2 ( port2_valid_in ) , 
    .Y ( in_fifo_wr_en[2] ) ) ;
INVX0_HVT phfnr_buf_957 ( .A ( ctmn_1552 ) , .Y ( phfnn_450 ) ) ;
AND2X1_HVT ctmi_1818 ( .A1 ( phfnn_433 ) , .A2 ( port3_valid_in ) , 
    .Y ( in_fifo_wr_en[3] ) ) ;
INVX0_HVT phfnr_buf_958 ( .A ( ctmn_1566 ) , .Y ( phfnn_451 ) ) ;
OAI21X1_HVT ctmi_1820 ( .A1 ( HFSNET_2 ) , .A2 ( HFSNET_0 ) , 
    .A3 ( HFSNET_7 ) , .Y ( N6 ) ) ;
INVX0_HVT phfnr_buf_960 ( .A ( ctmn_1525 ) , .Y ( phfnn_453 ) ) ;
AND2X1_HVT ctmi_1823 ( .A1 ( phfnn_434 ) , .A2 ( in_fifo_dout_3_[10] ) , 
    .Y ( B_NET_1578 ) ) ;
AND2X1_HVT ctmi_1824 ( .A1 ( phfnn_434 ) , .A2 ( in_fifo_dout_3_[9] ) , 
    .Y ( B_NET_1579 ) ) ;
AND2X1_HVT ctmi_1825 ( .A1 ( phfnn_434 ) , .A2 ( in_fifo_dout_3_[8] ) , 
    .Y ( B_NET_1580 ) ) ;
AND2X1_HVT ctmi_1826 ( .A1 ( phfnn_434 ) , .A2 ( in_fifo_dout_3_[15] ) , 
    .Y ( B_NET_1581 ) ) ;
AND2X1_HVT ctmi_1827 ( .A1 ( phfnn_434 ) , .A2 ( in_fifo_dout_3_[14] ) , 
    .Y ( B_NET_1582 ) ) ;
AND2X1_HVT ctmi_1828 ( .A1 ( phfnn_434 ) , .A2 ( in_fifo_dout_3_[13] ) , 
    .Y ( B_NET_1583 ) ) ;
AND2X1_HVT ctmi_1829 ( .A1 ( phfnn_434 ) , .A2 ( in_fifo_dout_3_[12] ) , 
    .Y ( B_NET_1584 ) ) ;
AND3X1_HVT ctmi_336 ( .A1 ( grant_valid_q[3] ) , .A2 ( grant_idx_q_3_[1] ) , 
    .A3 ( ctmn_1641 ) , .Y ( ctmn_1646 ) ) ;
AO22X1_HVT ctmi_1831 ( .A1 ( ctmn_1516 ) , .A2 ( ctmn_1720 ) , 
    .A3 ( rr_ptr_1_[0] ) , .A4 ( ctmn_1721 ) , .Y ( ctmn_1722 ) ) ;
AO22X1_HVT ctmi_1832 ( .A1 ( ctmn_1520 ) , .A2 ( ctmn_1525 ) , 
    .A3 ( ctmn_1718 ) , .A4 ( ctmn_1719 ) , .Y ( ctmn_1720 ) ) ;
MUX21X1_HVT ctmi_1833 ( .A1 ( ctmn_1520 ) , .A2 ( ctmn_1525 ) , 
    .S0 ( rr_ptr_1_[1] ) , .Y ( ctmn_1718 ) ) ;
MUX41X1_HVT ctmi_1834 ( .A1 ( ctmn_1530 ) , .A3 ( ctmn_1528 ) , 
    .A2 ( ctmn_1528 ) , .A4 ( ctmn_1530 ) , .S0 ( rr_ptr_1_[0] ) , 
    .S1 ( rr_ptr_1_[1] ) , .Y ( ctmn_1719 ) ) ;
NAND2X0_HVT ctmi_1835 ( .A1 ( ctmn_1531 ) , .A2 ( ctmn_1720 ) , 
    .Y ( ctmn_1721 ) ) ;
INVX0_HVT phfnr_buf_962 ( .A ( ctmn_1553 ) , .Y ( phfnn_455 ) ) ;
INVX0_HVT phfnr_buf_967 ( .A ( phfnn_183 ) , .Y ( phfnn_460 ) ) ;
OA221X1_HVT ctmi_1838 ( .A1 ( phfnn_453 ) , .A2 ( ctmn_1516 ) , 
    .A3 ( phfnn_453 ) , .A4 ( ctmn_1719 ) , .A5 ( rr_ptr_1_[1] ) , 
    .Y ( ctmn_1724 ) ) ;
INVX0_HVT phfnr_buf_970 ( .A ( ctmn_1732 ) , .Y ( phfnn_463 ) ) ;
INVX0_HVT ctmTdsLR_1_1075 ( .A ( ctmn_1545 ) , .Y ( tmp_net535 ) ) ;
AND3X1_HVT ctmTdsLR_2_1076 ( .A1 ( tmp_net535 ) , .A2 ( ctmn_1536 ) , 
    .A3 ( ctmn_1539 ) , .Y ( phfnn_181 ) ) ;
AND3X1_HVT ctmi_338 ( .A1 ( grant_valid_q[1] ) , .A2 ( ctmn_1600 ) , 
    .A3 ( ctmn_1602 ) , .Y ( ctmn_1606 ) ) ;
AO22X1_HVT ctmi_1843 ( .A1 ( ctmn_1547 ) , .A2 ( ctmn_1730 ) , 
    .A3 ( rr_ptr_0_[0] ) , .A4 ( ctmn_1731 ) , .Y ( ctmn_1732 ) ) ;
AO22X1_HVT ctmi_1844 ( .A1 ( ctmn_1550 ) , .A2 ( ctmn_1553 ) , 
    .A3 ( ctmn_1728 ) , .A4 ( ctmn_1729 ) , .Y ( ctmn_1730 ) ) ;
MUX21X1_HVT ctmi_1845 ( .A1 ( ctmn_1550 ) , .A2 ( ctmn_1553 ) , 
    .S0 ( rr_ptr_0_[1] ) , .Y ( ctmn_1728 ) ) ;
MUX41X1_HVT ctmi_1846 ( .A1 ( ctmn_1558 ) , .A3 ( ctmn_1556 ) , 
    .A2 ( ctmn_1556 ) , .A4 ( ctmn_1558 ) , .S0 ( rr_ptr_0_[0] ) , 
    .S1 ( rr_ptr_0_[1] ) , .Y ( ctmn_1729 ) ) ;
NAND2X0_HVT ctmi_1847 ( .A1 ( ctmn_1559 ) , .A2 ( ctmn_1730 ) , 
    .Y ( ctmn_1731 ) ) ;
INVX0_HVT phfnr_buf_971 ( .A ( ctmn_1697 ) , .Y ( phfnn_464 ) ) ;
AO221X1_HVT ctmi_1036 ( .A1 ( ctmn_1783 ) , .A2 ( ctmn_1783 ) , 
    .A3 ( ctmn_1649 ) , .A4 ( pending_mask_0_[3] ) , .A5 ( ctmn_1787 ) , 
    .Y ( ctmn_1788 ) ) ;
OA221X1_HVT ctmi_1850 ( .A1 ( phfnn_455 ) , .A2 ( ctmn_1547 ) , 
    .A3 ( phfnn_455 ) , .A4 ( ctmn_1729 ) , .A5 ( rr_ptr_0_[1] ) , 
    .Y ( ctmn_1734 ) ) ;
AO221X1_HVT ctmi_1037 ( .A1 ( ctmn_1761 ) , .A2 ( ctmn_1761 ) , 
    .A3 ( ctmn_1754 ) , .A4 ( pending_mask_3_[0] ) , .A5 ( ctmn_1799 ) , 
    .Y ( ctmn_1800 ) ) ;
INVX0_HVT ctmTdsLR_1_1077 ( .A ( ctmn_1573 ) , .Y ( tmp_net536 ) ) ;
AND3X1_HVT ctmTdsLR_2_1078 ( .A1 ( tmp_net536 ) , .A2 ( ctmn_1564 ) , 
    .A3 ( ctmn_1567 ) , .Y ( phfnn_183 ) ) ;
OA221X1_HVT ctmi_1854 ( .A1 ( phfnn_464 ) , .A2 ( phfnn_183 ) , 
    .A3 ( phfnn_464 ) , .A4 ( rr_ptr_3_[0] ) , .A5 ( HFSNET_7 ) , .Y ( N45 ) ) ;
NBUFFX2_HVT HFSBUF_142_1038 ( .A ( state[0] ) , .Y ( HFSNET_0 ) ) ;
INVX0_HVT HFSINV_152_1039 ( .A ( B_NET_1559 ) , .Y ( HFSNET_1 ) ) ;
OA221X1_HVT ctmi_1857 ( .A1 ( ctmn_1740 ) , .A2 ( ctmn_1741 ) , 
    .A3 ( ctmn_1740 ) , .A4 ( ctmn_1697 ) , .A5 ( HFSNET_7 ) , .Y ( N44 ) ) ;
NAND2X0_HVT ctmi_1757 ( .A1 ( in_fifo_empty[2] ) , 
    .A2 ( in_fifo_dout_2_[8] ) , .Y ( B_NET_1559 ) ) ;
NBUFFX4_HVT HFSBUF_752_1056 ( .A ( rst_n ) , .Y ( HFSNET_7 ) ) ;
OA21X1_HVT ctmi_1920 ( .A1 ( phfnn_436 ) , .A2 ( HFSNET_2 ) , 
    .A3 ( pending_mask_0_[1] ) , .Y ( ctmn_1782 ) ) ;
AO22X1_HVT ctmi_1921 ( .A1 ( HFSNET_7 ) , .A2 ( ctmn_1783 ) , 
    .A3 ( parsed_tgt_0_[2] ) , .A4 ( ctmn_1781 ) , .Y ( N15 ) ) ;
AND2X1_HVT ctmi_1922 ( .A1 ( ctmn_1622 ) , .A2 ( pending_mask_0_[2] ) , 
    .Y ( ctmn_1783 ) ) ;
AO22X1_HVT ctmi_1923 ( .A1 ( pending_mask_0_[3] ) , .A2 ( ctmn_1784 ) , 
    .A3 ( parsed_tgt_0_[3] ) , .A4 ( ctmn_1781 ) , .Y ( N14 ) ) ;
OA21X1_HVT ctmi_1924 ( .A1 ( ctmn_1649 ) , .A2 ( HFSNET_2 ) , 
    .A3 ( HFSNET_7 ) , .Y ( ctmn_1784 ) ) ;
NAND4X0_HVT ctmi_1926 ( .A1 ( HFSNET_0 ) , .A2 ( parsed_drop[0] ) , 
    .A3 ( in_fifo_empty[0] ) , .A4 ( HFSNET_2 ) , .Y ( ctmn_1785 ) ) ;
AO22X1_HVT ctmi_1927 ( .A1 ( pending_mask_0_[1] ) , .A2 ( phfnn_436 ) , 
    .A3 ( ctmn_1587 ) , .A4 ( pending_mask_0_[0] ) , .Y ( ctmn_1786 ) ) ;
NBUFFX8_HVT HFSBUF_355_1057 ( .A ( rst_n ) , .Y ( HFSNET_8 ) ) ;
NAND3X0_HVT ctmi_1929 ( .A1 ( ctmn_1576 ) , .A2 ( in_fifo_empty[0] ) , 
    .A3 ( ctmn_1780 ) , .Y ( ctmn_1787 ) ) ;
NAND4X0_RVT ctmi_1521 ( .A1 ( in_fifo_empty[1] ) , .A2 ( HFSNET_3 ) , 
    .A3 ( in_fifo_empty[3] ) , .A4 ( HFSNET_4 ) , .Y ( ctmn_1515 ) ) ;
NBUFFX8_HVT HFSBUF_156_1058 ( .A ( rst_n ) , .Y ( HFSNET_9 ) ) ;
AO22X1_HVT ctmi_1525 ( .A1 ( ctmn_1516 ) , .A2 ( ctmn_1518 ) , 
    .A3 ( rr_ptr_1_[0] ) , .A4 ( ctmn_1519 ) , .Y ( ctmn_1520 ) ) ;
AND3X1_HVT ctmi_340 ( .A1 ( grant_valid_q[2] ) , .A2 ( grant_idx_q_2_[0] ) , 
    .A3 ( ctmn_1621 ) , .Y ( ctmn_1629 ) ) ;
NAND2X0_HVT ctmi_1527 ( .A1 ( pending_mask_0_[1] ) , 
    .A2 ( in_fifo_empty[0] ) , .Y ( ctmn_1518 ) ) ;
OAI21X1_HVT ctmTdsLR_1_1067 ( .A1 ( ctmn_1561 ) , .A2 ( rr_ptr_3_[1] ) , 
    .A3 ( ctmn_1694 ) , .Y ( ctmn_1701 ) ) ;
NAND2X0_HVT ctmi_1529 ( .A1 ( pending_mask_1_[1] ) , .A2 ( phfnn_430 ) , 
    .Y ( ctmn_1519 ) ) ;
AO22X1_HVT ctmi_1530 ( .A1 ( ctmn_1516 ) , .A2 ( ctmn_1522 ) , 
    .A3 ( rr_ptr_1_[0] ) , .A4 ( ctmn_1524 ) , .Y ( ctmn_1525 ) ) ;
NAND2X0_HVT ctmi_1531 ( .A1 ( pending_mask_2_[1] ) , 
    .A2 ( in_fifo_empty[2] ) , .Y ( ctmn_1522 ) ) ;
AND4X4_HVT ctmi_1591 ( .A1 ( ctmn_1579 ) , .A2 ( grant_valid_q[0] ) , 
    .A3 ( grant_idx_q_0_[0] ) , .A4 ( ctmn_1580 ) , .Y ( ctmn_1581 ) ) ;
OAI21X1_HVT ctmTdsLR_1_1068 ( .A1 ( ctmn_1533 ) , .A2 ( rr_ptr_2_[1] ) , 
    .A3 ( ctmn_1704 ) , .Y ( ctmn_1711 ) ) ;
AND2X1_HVT ctmi_1593 ( .A1 ( phfnn_430 ) , .A2 ( ctmn_1576 ) , 
    .Y ( ctmn_1580 ) ) ;
AO22X1_HVT ctmi_1594 ( .A1 ( in_fifo_dout_2_[7] ) , .A2 ( ctmn_1586 ) , 
    .A3 ( in_fifo_dout_0_[7] ) , .A4 ( ctmn_1590 ) , .Y ( ctmn_1591 ) ) ;
AND2X1_HVT ctmi_1509 ( .A1 ( phfnn_430 ) , .A2 ( in_fifo_dout_1_[11] ) , 
    .Y ( B_NET_1535 ) ) ;
OAI21X1_HVT ctmTdsLR_1_1069 ( .A1 ( ctmn_1516 ) , .A2 ( rr_ptr_1_[1] ) , 
    .A3 ( ctmn_1719 ) , .Y ( ctmn_1726 ) ) ;
OAI222X1_HVT ctmi_342 ( .A1 ( ctmn_1699 ) , .A2 ( ctmn_1701 ) , 
    .A3 ( ctmn_1699 ) , .A4 ( ctmn_1564 ) , .A5 ( ctmn_1570 ) , 
    .A6 ( ctmn_1696 ) , .Y ( ctmn_1741 ) ) ;
OAI21X1_HVT ctmTdsLR_1_1070 ( .A1 ( ctmn_1547 ) , .A2 ( rr_ptr_0_[1] ) , 
    .A3 ( ctmn_1729 ) , .Y ( ctmn_1736 ) ) ;
NAND2X0_HVT ctmi_1533 ( .A1 ( pending_mask_3_[1] ) , .A2 ( phfnn_434 ) , 
    .Y ( ctmn_1524 ) ) ;
OR2X1_HVT ctmi_1535 ( .A1 ( ctmn_1528 ) , .A2 ( ctmn_1530 ) , 
    .Y ( ctmn_1531 ) ) ;
AO22X1_HVT ctmi_1536 ( .A1 ( pending_mask_2_[1] ) , .A2 ( in_fifo_empty[2] ) , 
    .A3 ( ctmn_1516 ) , .A4 ( phfnn_448 ) , .Y ( ctmn_1528 ) ) ;
AO22X1_HVT ctmi_1538 ( .A1 ( pending_mask_0_[1] ) , .A2 ( in_fifo_empty[0] ) , 
    .A3 ( ctmn_1516 ) , .A4 ( phfnn_444 ) , .Y ( ctmn_1530 ) ) ;
AO22X1_HVT ctmi_1543 ( .A1 ( ctmn_1533 ) , .A2 ( ctmn_1534 ) , 
    .A3 ( rr_ptr_2_[0] ) , .A4 ( ctmn_1535 ) , .Y ( ctmn_1536 ) ) ;
NAND2X0_HVT ctmi_1545 ( .A1 ( pending_mask_0_[2] ) , 
    .A2 ( in_fifo_empty[0] ) , .Y ( ctmn_1534 ) ) ;
NAND2X0_HVT ctmi_1546 ( .A1 ( pending_mask_1_[2] ) , .A2 ( phfnn_430 ) , 
    .Y ( ctmn_1535 ) ) ;
AO22X1_HVT ctmi_1547 ( .A1 ( ctmn_1533 ) , .A2 ( ctmn_1537 ) , 
    .A3 ( rr_ptr_2_[0] ) , .A4 ( ctmn_1538 ) , .Y ( ctmn_1539 ) ) ;
NAND2X0_HVT ctmi_1548 ( .A1 ( pending_mask_2_[2] ) , 
    .A2 ( in_fifo_empty[2] ) , .Y ( ctmn_1537 ) ) ;
NAND2X0_HVT ctmi_1549 ( .A1 ( pending_mask_3_[2] ) , .A2 ( phfnn_434 ) , 
    .Y ( ctmn_1538 ) ) ;
OR2X1_HVT ctmi_1550 ( .A1 ( ctmn_1542 ) , .A2 ( ctmn_1544 ) , 
    .Y ( ctmn_1545 ) ) ;
AO22X1_HVT ctmi_1551 ( .A1 ( pending_mask_2_[2] ) , .A2 ( in_fifo_empty[2] ) , 
    .A3 ( ctmn_1533 ) , .A4 ( phfnn_449 ) , .Y ( ctmn_1542 ) ) ;
AO22X1_HVT ctmi_1553 ( .A1 ( pending_mask_0_[2] ) , .A2 ( in_fifo_empty[0] ) , 
    .A3 ( ctmn_1533 ) , .A4 ( phfnn_445 ) , .Y ( ctmn_1544 ) ) ;
AO22X1_HVT ctmi_1558 ( .A1 ( ctmn_1547 ) , .A2 ( ctmn_1548 ) , 
    .A3 ( rr_ptr_0_[0] ) , .A4 ( ctmn_1549 ) , .Y ( ctmn_1550 ) ) ;
OAI22X1_HVT ctmi_344 ( .A1 ( ctmn_1741 ) , .A2 ( ctmn_1697 ) , 
    .A3 ( phfnn_460 ) , .A4 ( phfnn_157 ) , .Y ( ctmn_1740 ) ) ;
NAND2X0_HVT ctmi_1560 ( .A1 ( pending_mask_0_[0] ) , 
    .A2 ( in_fifo_empty[0] ) , .Y ( ctmn_1548 ) ) ;
NAND2X0_HVT ctmi_1561 ( .A1 ( pending_mask_1_[0] ) , .A2 ( phfnn_430 ) , 
    .Y ( ctmn_1549 ) ) ;
AO22X1_HVT ctmi_1562 ( .A1 ( ctmn_1547 ) , .A2 ( ctmn_1551 ) , 
    .A3 ( rr_ptr_0_[0] ) , .A4 ( ctmn_1552 ) , .Y ( ctmn_1553 ) ) ;
NAND2X0_HVT ctmi_1563 ( .A1 ( pending_mask_2_[0] ) , 
    .A2 ( in_fifo_empty[2] ) , .Y ( ctmn_1551 ) ) ;
NAND2X0_HVT ctmi_1564 ( .A1 ( pending_mask_3_[0] ) , .A2 ( phfnn_434 ) , 
    .Y ( ctmn_1552 ) ) ;
OR2X1_HVT ctmi_1565 ( .A1 ( ctmn_1556 ) , .A2 ( ctmn_1558 ) , 
    .Y ( ctmn_1559 ) ) ;
AO22X1_HVT ctmi_1566 ( .A1 ( pending_mask_2_[0] ) , .A2 ( in_fifo_empty[2] ) , 
    .A3 ( ctmn_1547 ) , .A4 ( phfnn_450 ) , .Y ( ctmn_1556 ) ) ;
AO22X1_HVT ctmi_1568 ( .A1 ( pending_mask_0_[0] ) , .A2 ( in_fifo_empty[0] ) , 
    .A3 ( ctmn_1547 ) , .A4 ( phfnn_446 ) , .Y ( ctmn_1558 ) ) ;
AO22X1_HVT ctmi_1573 ( .A1 ( ctmn_1561 ) , .A2 ( ctmn_1562 ) , 
    .A3 ( rr_ptr_3_[0] ) , .A4 ( ctmn_1563 ) , .Y ( ctmn_1564 ) ) ;
NAND2X0_HVT ctmi_1575 ( .A1 ( pending_mask_0_[3] ) , 
    .A2 ( in_fifo_empty[0] ) , .Y ( ctmn_1562 ) ) ;
NAND2X0_HVT ctmi_1576 ( .A1 ( pending_mask_1_[3] ) , .A2 ( phfnn_430 ) , 
    .Y ( ctmn_1563 ) ) ;
AO22X1_HVT ctmi_1577 ( .A1 ( ctmn_1561 ) , .A2 ( ctmn_1565 ) , 
    .A3 ( rr_ptr_3_[0] ) , .A4 ( ctmn_1566 ) , .Y ( ctmn_1567 ) ) ;
NAND2X0_HVT ctmi_1578 ( .A1 ( pending_mask_2_[3] ) , 
    .A2 ( in_fifo_empty[2] ) , .Y ( ctmn_1565 ) ) ;
NAND2X0_HVT ctmi_1579 ( .A1 ( pending_mask_3_[3] ) , .A2 ( phfnn_434 ) , 
    .Y ( ctmn_1566 ) ) ;
OR2X1_HVT ctmi_1580 ( .A1 ( ctmn_1570 ) , .A2 ( ctmn_1572 ) , 
    .Y ( ctmn_1573 ) ) ;
AO22X1_HVT ctmi_1581 ( .A1 ( pending_mask_2_[3] ) , .A2 ( in_fifo_empty[2] ) , 
    .A3 ( ctmn_1561 ) , .A4 ( phfnn_451 ) , .Y ( ctmn_1570 ) ) ;
AO22X1_HVT ctmi_1583 ( .A1 ( pending_mask_0_[3] ) , .A2 ( in_fifo_empty[0] ) , 
    .A3 ( ctmn_1561 ) , .A4 ( phfnn_447 ) , .Y ( ctmn_1572 ) ) ;
OR4X1_HVT ctmi_1586 ( .A1 ( N8 ) , .A2 ( N9 ) , .A3 ( N7 ) , .A4 ( N10 ) , 
    .Y ( ctmn_1575 ) ) ;
AND2X1_HVT ctmi_1595 ( .A1 ( in_fifo_empty[2] ) , .A2 ( ctmn_1585 ) , 
    .Y ( ctmn_1586 ) ) ;
AND2X2_HVT ctmi_1596 ( .A1 ( ctmn_1576 ) , .A2 ( phfnn_442 ) , 
    .Y ( ctmn_1585 ) ) ;
OR3X1_HVT ctmi_1597 ( .A1 ( grant_idx_q_0_[0] ) , .A2 ( ctmn_1582 ) , 
    .A3 ( ctmn_1579 ) , .Y ( ctmn_1583 ) ) ;
AND2X2_HVT ctmi_1600 ( .A1 ( in_fifo_empty[0] ) , .A2 ( ctmn_1589 ) , 
    .Y ( ctmn_1590 ) ) ;
AND2X2_HVT ctmi_1601 ( .A1 ( phfnn_443 ) , .A2 ( ctmn_1576 ) , 
    .Y ( ctmn_1589 ) ) ;
OR3X1_HVT ctmi_1602 ( .A1 ( grant_idx_q_0_[0] ) , .A2 ( grant_idx_q_0_[1] ) , 
    .A3 ( ctmn_1582 ) , .Y ( ctmn_1587 ) ) ;
SDFFX1_HVT grant_valid_q_reg_1_ ( .D ( N8 ) , .SI ( 1'b0 ) , .SE ( 1'b0 ) , 
    .CLK ( clk_clock_gate_grant_idx_q_reg ) , .Q ( grant_valid_q[1] ) ) ;
CGLPPRX2_HVT clock_gate_grant_idx_q_reg ( .SE ( 1'b0 ) , .EN ( N6 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_grant_idx_q_reg ) ) ;
CGLPPRX2_HVT clock_gate_pending_mask_reg ( .SE ( 1'b0 ) , .EN ( N13 ) , 
    .CLK ( clk ) , .GCLK ( clk_clock_gate_pending_mask_reg ) ) ;
endmodule


module switch_4port_synth_top ( clk , rst_n , p0_valid_in , p0_source_in , 
    p0_target_in , p0_data_in , p0_valid_out , p0_source_out , p0_target_out , 
    p0_data_out , p1_valid_in , p1_source_in , p1_target_in , p1_data_in , 
    p1_valid_out , p1_source_out , p1_target_out , p1_data_out , p2_valid_in , 
    p2_source_in , p2_target_in , p2_data_in , p2_valid_out , p2_source_out , 
    p2_target_out , p2_data_out , p3_valid_in , p3_source_in , p3_target_in , 
    p3_data_in , p3_valid_out , p3_source_out , p3_target_out , p3_data_out ) ;
input  clk ;
input  rst_n ;
input  p0_valid_in ;
input  [3:0] p0_source_in ;
input  [3:0] p0_target_in ;
input  [7:0] p0_data_in ;
output p0_valid_out ;
output [3:0] p0_source_out ;
output [3:0] p0_target_out ;
output [7:0] p0_data_out ;
input  p1_valid_in ;
input  [3:0] p1_source_in ;
input  [3:0] p1_target_in ;
input  [7:0] p1_data_in ;
output p1_valid_out ;
output [3:0] p1_source_out ;
output [3:0] p1_target_out ;
output [7:0] p1_data_out ;
input  p2_valid_in ;
input  [3:0] p2_source_in ;
input  [3:0] p2_target_in ;
input  [7:0] p2_data_in ;
output p2_valid_out ;
output [3:0] p2_source_out ;
output [3:0] p2_target_out ;
output [7:0] p2_data_out ;
input  p3_valid_in ;
input  [3:0] p3_source_in ;
input  [3:0] p3_target_in ;
input  [7:0] p3_data_in ;
output p3_valid_out ;
output [3:0] p3_source_out ;
output [3:0] p3_target_out ;
output [7:0] p3_data_out ;

switch_4port_I_port0_port_if__I_port1_port_if__I_port2_port_if__I_port3_port_if__ dut ( 
    .clk ( clk ) , .rst_n ( rst_n ) , .port0_valid_in ( p0_valid_in ) , 
    .port0_source_in ( p0_source_in ) , .port0_target_in ( p0_target_in ) , 
    .port0_data_in ( p0_data_in ) , .port0_valid_out ( p0_valid_out ) , 
    .port0_source_out ( p0_source_out ) , 
    .port0_target_out ( p0_target_out ) , .port0_data_out ( p0_data_out ) , 
    .port1_valid_in ( p1_valid_in ) , .port1_source_in ( p1_source_in ) , 
    .port1_target_in ( p1_target_in ) , .port1_data_in ( p1_data_in ) , 
    .port1_valid_out ( p1_valid_out ) , .port1_source_out ( p1_source_out ) , 
    .port1_target_out ( p1_target_out ) , .port1_data_out ( p1_data_out ) , 
    .port2_valid_in ( p2_valid_in ) , .port2_source_in ( p2_source_in ) , 
    .port2_target_in ( p2_target_in ) , .port2_data_in ( p2_data_in ) , 
    .port2_valid_out ( p2_valid_out ) , .port2_source_out ( p2_source_out ) , 
    .port2_target_out ( p2_target_out ) , .port2_data_out ( p2_data_out ) , 
    .port3_valid_in ( p3_valid_in ) , .port3_source_in ( p3_source_in ) , 
    .port3_target_in ( p3_target_in ) , .port3_data_in ( p3_data_in ) , 
    .port3_valid_out ( p3_valid_out ) , .port3_source_out ( p3_source_out ) , 
    .port3_target_out ( p3_target_out ) , .port3_data_out ( p3_data_out ) ) ;
endmodule


