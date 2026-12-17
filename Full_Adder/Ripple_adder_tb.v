
module ripple_adder_tb;

reg [3:0] A;
reg [3:0] B;
reg Cin;

wire [3:0] Sum;
wire Cout;

reg [4:0] expected;

integer i, j, k;
integer test_count;

ripple_adder uut(
    .A(A),
    .B(B),
    .Cin(Cin),
    .Sum(Sum),
    .Cout(Cout)
);

initial begin

    $dumpfile("ripple_adder.vcd");
    $dumpvars(0, ripple_adder_tb);

    test_count = 0;

    for(i = 0; i < 16; i = i + 1) begin
        for(j = 0; j < 16; j = j + 1) begin
            for(k = 0; k < 2; k = k + 1) begin

                A = i;
                B = j;
                Cin = k;

                expected = A + B + Cin;

                #10;

                test_count = test_count + 1;

                if ({Cout, Sum} !== expected) begin
                    $display("FAIL: A=%b B=%b Cin=%b",
                             A, B, Cin);
                    $display("Expected=%b Actual=%b",
                             expected, {Cout, Sum});
                end

            end
        end
    end

    $display("Total combinations tested = %d", test_count);
    $display("Simulation completed!");

    $finish;

end

endmodule
