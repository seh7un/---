module led_test(
    input  wire clk,
    output wire [3:0] led
);

reg [24:0] counter = 0;
always @(posedge clk)
    counter <= counter + 1;

// Active low: 0 = ON, 1 = OFF
assign led[0] = counter[24]; // ~1.5 Hz
assign led[1] = counter[23]; // ~3 Hz
assign led[2] = counter[22]; // ~6 Hz
assign led[3] = counter[21]; // ~12 Hz

endmodule
