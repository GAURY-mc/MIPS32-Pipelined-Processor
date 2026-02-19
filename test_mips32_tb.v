module test_mips32;

reg clk1, clk2;
integer k;

pipe_MIPS32 mips (clk1, clk2);

// ---------------- Clock Generation ----------------
initial
begin
    clk1 = 0; clk2 = 0;
    repeat (40)
    begin
        #5 clk1 = 1; #5 clk1 = 0;
        #5 clk2 = 1; #5 clk2 = 0;
    end
end

// ---------------- Program Loading ----------------
initial
begin
    // Initialize registers
    for (k=0; k<32; k++)
        mips.Reg[k] = k;

    // ADDI R1, R0, 10
    mips.Mem[0] = {6'b001010, 5'b00000, 5'b00001, 16'd10};

    // ADDI R2, R0, 20
    mips.Mem[1] = {6'b001010, 5'b00000, 5'b00010, 16'd20};

    // ADDI R3, R0, 25
    mips.Mem[2] = {6'b001010, 5'b00000, 5'b00011, 16'd25};

    // ADD R4, R1, R2
    mips.Mem[3] = {6'b000000, 5'b00001, 5'b00010, 5'b00100, 11'd0};

    // ADD R5, R4, R3
    mips.Mem[4] = {6'b000000, 5'b00100, 5'b00011, 5'b00101, 11'd0};

    // HLT
    mips.Mem[5] = {6'b111111, 26'd0};

    mips.HALTED = 0;
    mips.PC = 0;
    mips.TAKEN_BRANCH = 0;

    #300

    $display("===== Register Values =====");
    for (k=0; k<6; k++)
        $display ("R%0d = %0d", k, mips.Reg[k]);
end

// ---------------- VCD Dump ----------------
initial
begin
    $dumpfile ("mips.vcd");
    $dumpvars (0, test_mips32);
    #350 $finish;
end

endmodule
