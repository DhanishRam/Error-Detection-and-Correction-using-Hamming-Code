`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company:
// Engineer:
//
// Create Date: 05.06.2026
// Design Name: Hamming (7,4) Decoder
// Module Name: reciver_end_hamming_code
// Description:
// Detects and corrects a single-bit error in a Hamming(7,4) code.
// Generates:
// 1. Corrected codeword
// 2. Error position
// 3. Error detection flag
// 4. Original 4-bit data
//////////////////////////////////////////////////////////////////////////////////

module reciver_end_hamming_code(

    input  [6:0] code_in,
    output [3:0] data_out,
    output [2:0] error_posn,
    output       error_det,
    output [6:0] corrected_code

);

wire p1, p2, p3;
wire d1, d2, d3, d4;

wire s1, s2, s3;
wire [2:0] syndrome;

reg [6:0] corrected;

// Encoder format:
// {d4,d3,d2,p3,d1,p2,p1}

assign {d4,d3,d2,p3,d1,p2,p1} = code_in;

// Syndrome Calculation

assign s1 = p1 ^ d1 ^ d2 ^ d4;
assign s2 = p2 ^ d1 ^ d3 ^ d4;
assign s3 = p3 ^ d2 ^ d3 ^ d4;

assign syndrome = {s3,s2,s1};

// Error Information

assign error_posn = syndrome;
assign error_det = |syndrome;

// Single Bit Error Correction

always @(*) begin

    corrected = code_in;

    case(syndrome)

        3'b000 : corrected = code_in;

        3'b001 : corrected = code_in ^ 7'b0000001;
        3'b010 : corrected = code_in ^ 7'b0000010;
        3'b011 : corrected = code_in ^ 7'b0000100;
        3'b100 : corrected = code_in ^ 7'b0001000;
        3'b101 : corrected = code_in ^ 7'b0010000;
        3'b110 : corrected = code_in ^ 7'b0100000;
        3'b111 : corrected = code_in ^ 7'b1000000;

        default : corrected = code_in;

    endcase

end

assign corrected_code = corrected;

// Recover Original Data Bits

assign data_out[0] = corrected[2];
assign data_out[1] = corrected[4];
assign data_out[2] = corrected[5];
assign data_out[3] = corrected[6];

endmodule