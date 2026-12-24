`timescale 1ns / 1ps

module alu_4bit_tb;

reg [3:0] A;
reg [3:0] B;
reg [2:0] sel;

wire [3:0] result;
wire status;

// ALU Instantiation
alu_4bit uut (
    .A(A),
    .B(B),
    .sel(sel),
    .result(result),
    .status(status)
);

  initial begin

    $monitor("Time=%0t A=%b B=%b sel=%b result=%b status=%b",
              $time, A, B, sel, result, status);

    A = 4'b0101; B = 4'b0011; sel = 3'b000;
    #10;

    A = 4'b1000; B = 4'b0010; sel = 3'b001;
    #10;

    A = 4'b1100; B = 4'b1010; sel = 3'b010;
    #10;

    A = 4'b1100; B = 4'b1010; sel = 3'b011;
    #10;

    A = 4'b1100; B = 4'b1010; sel = 3'b100;
    #10;

    A = 4'b1100; B = 4'b0000; sel = 3'b101;
    #10;

    A = 4'b1111; B = 4'b0001; sel = 3'b000;
    #10;

    A = 4'b0011; B = 4'b1000; sel = 3'b001;
    #10;

    $finish;

end

endmodule
