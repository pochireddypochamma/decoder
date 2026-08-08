```verilog
// 2-to-4 Decoder
// Converts a 2-bit binary input into one of four active outputs.
//
// Inputs : A, B
// Outputs: Y0, Y1, Y2, Y3

module decoder_2to4 (
    input A,
    input B,
    output Y0,
    output Y1,
    output Y2,
    output Y3
);

    // Active-HIGH decoder outputs
    assign Y0 = ~A & ~B;
    assign Y1 = ~A &  B;
    assign Y2 =  A & ~B;
    assign Y3 =  A &  B;

endmodule
```
