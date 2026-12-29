# Hamming (7,4) in Verilog

A beginner digital design exercise in building an encoder and decoder from XOR gates. How can three parity checks tell a receiver **which one of seven bits changed**?

## Trace a word through the design

The [encoder](hammimg_encoder.v) puts even parity at positions 1, 2 and 4, counting from the right. The [decoder](reciver_end_hamming_code.v) recomputes the checks and reads their three-bit result as a position.

| Step | Bits | What to observe |
| --- | --- | --- |
| Input | `1011` | Four data bits |
| Encoded | `1010101` | All three parity checks pass |
| Flip position 3 by hand | `1010001` | Syndrome `011` identifies position 3 |
| Corrected | `1010101` | Extracting positions 7, 6, 5 and 3 gives `1011` |

## Run the supplied example

From the repository root with Icarus Verilog installed, run

```sh
iverilog -g2012 -s tb_hammimg_encoder -o hamming.vvp hammimg_encoder.v reciver_end_hamming_code.v tb_hammimg_encoder.v
vvp hamming.vvp
```

The [testbench](tb_hammimg_encoder.v) prints the encoded word twice. It connects the encoder directly to the decoder, so the injected error above is a worked example. To try it in simulation, change the decoder connection to `.code_in(data_out ^ 7'b0000100)` and inspect `error_pos`, `corrected_code` and `data_out_decoder` in the waveform.

**Limit.** This code corrects one bit per word. Two flipped bits can lead the decoder to change a third bit. A useful next exercise is to check all 16 inputs with each possible single-bit flip.

[Explore a larger FPGA fault capture and verification project](https://github.com/DhanishRam/faultscope-rewind)
