`timescale 1ns / 1ps

module low_power_alu #(
    parameter WIDTH = 8
)(
    input  wire [WIDTH-1:0] A,
    input  wire [WIDTH-1:0] B,
    input  wire [3:0]       opcode,
    input  wire             enable,
    input  wire             low_power_mode,

    output reg  [WIDTH-1:0] result,
    output reg              zero_flag,
    output reg              carry_flag,
    output reg              overflow_flag,
    output reg              negative_flag
);

    // Operand isolation wires
    wire [WIDTH-1:0] A_iso;
    wire [WIDTH-1:0] B_iso;

    // Extra bit for carry calculation
    reg [WIDTH:0] temp_result;

    /*
        Operand Isolation:
        When enable = 0, inputs are forced to zero.
        This reduces unnecessary switching activity.
    */
    assign A_iso = enable ? A : {WIDTH{1'b0}};
    assign B_iso = enable ? B : {WIDTH{1'b0}};

    always @(*) begin

        // Default values
        result        = {WIDTH{1'b0}};
        temp_result   = {(WIDTH+1){1'b0}};
        carry_flag    = 1'b0;
        overflow_flag = 1'b0;

        if (enable) begin

            case (opcode)

                4'b0000: begin
                    // ADD: A + B
                    temp_result = A_iso + B_iso;
                    result = temp_result[WIDTH-1:0];
                    carry_flag = temp_result[WIDTH];

                    // Signed overflow for addition
                    overflow_flag = (~A_iso[WIDTH-1] & ~B_iso[WIDTH-1] & result[WIDTH-1]) |
                                    ( A_iso[WIDTH-1] &  B_iso[WIDTH-1] & ~result[WIDTH-1]);
                end

                4'b0001: begin
                    // SUB: A - B
                    temp_result = A_iso - B_iso;
                    result = temp_result[WIDTH-1:0];
                    carry_flag = temp_result[WIDTH];

                    // Signed overflow for subtraction
                    overflow_flag = (~A_iso[WIDTH-1] & B_iso[WIDTH-1] & result[WIDTH-1]) |
                                    ( A_iso[WIDTH-1] & ~B_iso[WIDTH-1] & ~result[WIDTH-1]);
                end

                4'b0010: begin
                    // AND
                    result = A_iso & B_iso;
                end

                4'b0011: begin
                    // OR
                    result = A_iso | B_iso;
                end

                4'b0100: begin
                    // XOR
                    result = A_iso ^ B_iso;
                end

                4'b0101: begin
                    // NOT A
                    result = ~A_iso;
                end

                4'b0110: begin
                    // Shift Left
                    result = A_iso << 1;
                    carry_flag = A_iso[WIDTH-1];
                end

                4'b0111: begin
                    // Shift Right
                    result = A_iso >> 1;
                    carry_flag = A_iso[0];
                end

                4'b1000: begin
                    // Increment A
                    temp_result = A_iso + 1'b1;
                    result = temp_result[WIDTH-1:0];
                    carry_flag = temp_result[WIDTH];
                end

                4'b1001: begin
                    // Decrement A
                    temp_result = A_iso - 1'b1;
                    result = temp_result[WIDTH-1:0];
                    carry_flag = temp_result[WIDTH];
                end

                4'b1010: begin
                    // Compare A and B
                    // Result = 1 if A == B, otherwise 0
                    if (A_iso == B_iso)
                        result = {{(WIDTH-1){1'b0}}, 1'b1};
                    else
                        result = {WIDTH{1'b0}};
                end

                default: begin
                    result = {WIDTH{1'b0}};
                end

            endcase

        end else begin
            // ALU disabled condition
            result        = {WIDTH{1'b0}};
            carry_flag    = 1'b0;
            overflow_flag = 1'b0;
        end

        // Flag generation
        zero_flag     = (result == {WIDTH{1'b0}});
        negative_flag = result[WIDTH-1];

        // Low-power mode behavior
        if (low_power_mode && !enable) begin
            result        = {WIDTH{1'b0}};
            zero_flag     = 1'b1;
            carry_flag    = 1'b0;
            overflow_flag = 1'b0;
            negative_flag = 1'b0;
        end

    end

endmodule