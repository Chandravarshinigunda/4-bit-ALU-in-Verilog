module alu (
    input [3:0] a,
    input [3:0] b,
    input [2:0] opcode,
    output reg [3:0] result,
    output zero,
    output reg carry,
    output reg overflow
);

    reg [4:0] ext_result;

    always @(*) begin

        result = 4'b0000;
        ext_result = 5'b00000;
        carry = 1'b0;
        overflow = 1'b0;

        case (opcode)

            3'b000: begin
                ext_result = {1'b0,a} + {1'b0,b};
                result = ext_result[3:0];
                carry = ext_result[4];
                overflow = (~(a[3]^b[3])) &
                           (a[3]^result[3]);
            end

            3'b001: begin
                ext_result = {1'b0,a} - {1'b0,b};
                result = ext_result[3:0];
                carry = (a >= b);
                overflow = (a[3]^b[3]) &
                           (a[3]^result[3]);
            end

            3'b010: result = a & b;

            3'b011: result = a | b;

            3'b100: result = a ^ b;

            3'b101: result = a << 1;

            3'b110: result = a >> 1;

            3'b111: result = 4'b0000;

        endcase
    end

    assign zero = (result == 4'b0000);

endmodule
