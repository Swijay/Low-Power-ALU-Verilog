`timescale 1ns / 1ps

module tb_low_power_alu;

    parameter WIDTH = 8;

    reg  [WIDTH-1:0] A;
    reg  [WIDTH-1:0] B;
    reg  [3:0]       opcode;
    reg              enable;
    reg              low_power_mode;

    wire [WIDTH-1:0] result;
    wire             zero_flag;
    wire             carry_flag;
    wire             overflow_flag;
    wire             negative_flag;

    // DUT = Design Under Test
    low_power_alu #(
        .WIDTH(WIDTH)
    ) dut (
        .A(A),
        .B(B),
        .opcode(opcode),
        .enable(enable),
        .low_power_mode(low_power_mode),
        .result(result),
        .zero_flag(zero_flag),
        .carry_flag(carry_flag),
        .overflow_flag(overflow_flag),
        .negative_flag(negative_flag)
    );

    // Task to print result
    task print_result;
        begin
            $display("Time=%0t | A=%d | B=%d | Opcode=%b | Enable=%b | LowPower=%b | Result=%d | Z=%b C=%b V=%b N=%b",
                     $time, A, B, opcode, enable, low_power_mode, result,
                     zero_flag, carry_flag, overflow_flag, negative_flag);
        end
    endtask

    initial begin

        // VCD waveform file
        $dumpfile("waveforms/low_power_alu.vcd");
        $dumpvars(0, tb_low_power_alu);

        $display("=======================================");
        $display(" Low-Power ALU Simulation Started");
        $display("=======================================");

        // Initial values
        A = 0;
        B = 0;
        opcode = 4'b0000;
        enable = 0;
        low_power_mode = 0;
        #10;

        // Test 1: ALU disabled
        A = 8'd15;
        B = 8'd10;
        opcode = 4'b0000;
        enable = 0;
        low_power_mode = 1;
        #10;
        print_result();

        // Enable ALU
        enable = 1;
        low_power_mode = 0;

        // Test 2: ADD
        A = 8'd15;
        B = 8'd10;
        opcode = 4'b0000;
        #10;
        print_result();

        // Test 3: SUB
        A = 8'd20;
        B = 8'd5;
        opcode = 4'b0001;
        #10;
        print_result();

        // Test 4: AND
        A = 8'b10101010;
        B = 8'b11001100;
        opcode = 4'b0010;
        #10;
        print_result();

        // Test 5: OR
        opcode = 4'b0011;
        #10;
        print_result();

        // Test 6: XOR
        opcode = 4'b0100;
        #10;
        print_result();

        // Test 7: NOT A
        A = 8'b10101010;
        opcode = 4'b0101;
        #10;
        print_result();

        // Test 8: Shift Left
        A = 8'b10000001;
        opcode = 4'b0110;
        #10;
        print_result();

        // Test 9: Shift Right
        A = 8'b10000001;
        opcode = 4'b0111;
        #10;
        print_result();

        // Test 10: Increment A
        A = 8'd99;
        opcode = 4'b1000;
        #10;
        print_result();

        // Test 11: Decrement A
        A = 8'd99;
        opcode = 4'b1001;
        #10;
        print_result();

        // Test 12: Compare equal
        A = 8'd25;
        B = 8'd25;
        opcode = 4'b1010;
        #10;
        print_result();

        // Test 13: Compare not equal
        A = 8'd25;
        B = 8'd30;
        opcode = 4'b1010;
        #10;
        print_result();

        // Test 14: Zero flag test
        A = 8'd10;
        B = 8'd10;
        opcode = 4'b0001;
        #10;
        print_result();

        // Test 15: Carry flag test
        A = 8'd255;
        B = 8'd1;
        opcode = 4'b0000;
        #10;
        print_result();

        // Test 16: Overflow flag test
        A = 8'd127;
        B = 8'd1;
        opcode = 4'b0000;
        #10;
        print_result();

        // Test 17: Low-power mode again
        enable = 0;
        low_power_mode = 1;
        A = 8'd100;
        B = 8'd50;
        opcode = 4'b0000;
        #10;
        print_result();

        $display("=======================================");
        $display(" Low-Power ALU Simulation Completed");
        $display("=======================================");

        $finish;
    end

endmodule