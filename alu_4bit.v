module alu_4bit(
    input [3:0] A,
    input [3:0] B,
    input [2:0] sel,
    output reg [3:0] result,
    output reg status
);

always @(*) begin

    result = 4'b0000;
    status = 1'b0;

    case(sel)

        // Addition
        3'b000: begin
            {status, result} = A + B;
        end

        // Subtraction
        3'b001: begin
            result = A - B;
            status = (A < B);
        end

        // AND
        3'b010: begin
            result = A & B;
        end

        // OR
        3'b011: begin
            result = A | B;
        end

        // XOR
        3'b100: begin
            result = A ^ B;
        end

      // NOT
        3'b101: begin
            result = ~A;
        end

        default: begin
            result = 4'b0000;
            status = 1'b0;
        end

    endcase

end

endmodule


        // NOT
        3'b101: begin
            result = ~A;
        end
