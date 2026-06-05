`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05.06.2026 17:05:10
// Design Name: 
// Module Name: tb_hammimg_encoder
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


`timescale 1ns / 1ps

module tb_hammimg_encoder();

reg [3:0] data_in;

wire [6:0] data_out;
wire [3:0] data_out_decoder;
wire [2:0] error_pos;
wire error_detected;
wire [6:0] corrected_code;

// Encoder Instantiation

hammimg_encoder uut (
    .data_in(data_in),
    .data_out(data_out)
);

// Decoder Instantiation

reciver_end_hamming_code uut1 (
    .code_in(data_out),
    .data_out(data_out_decoder),
    .error_posn(error_pos),
    .error_det(error_detected),
    .corrected_code(corrected_code)
);

initial begin
    data_in = 4'b1011;
    #10;
    $display("the value of data_out is %b",data_out);
    #10;
    $display("the value of data_out is %b",data_out);
    #10;
    $finish;

end

endmodule
