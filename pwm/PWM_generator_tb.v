`timescale 1ns/1ps

module pwm_generator_tb;

    reg        clk;
    reg        reset;
    reg [7:0]  duty_cycle;
    wire       pwm_out;

    // Instantiate PWM Generator
    pwm_generator uut (
        .clk(clk),
        .reset(reset),
        .duty_cycle(duty_cycle),
        .pwm_out(pwm_out)
    );

    // Clock generation: 10 ns period
    always #5 clk = ~clk;

    initial begin
        // Initialize signals
        clk = 1'b0;
        reset = 1'b1;
        duty_cycle = 8'd0;

        // Reset
        #20;
        reset = 1'b0;

        // 25% duty cycle
        duty_cycle = 8'd64;
        #2560;

        // 50% duty cycle
        duty_cycle = 8'd128;
        #2560;

        // 75% duty cycle
        duty_cycle = 8'd192;
        #2560;

        // 100% duty cycle
        duty_cycle = 8'd255;
        #2560;

        $finish;
    end

    // Display values
    initial begin
        $monitor("Time=%0t | Reset=%b | Duty Cycle=%d | PWM=%b",
                 $time, reset, duty_cycle, pwm_out);
    end

endmodule