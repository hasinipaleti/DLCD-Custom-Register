`timescale 1ns / 1ps  

// makes the unit time as nanosecond and precision time as pikosecond

module tb_custom_register;

    reg clk;
    reg rst_n;
    reg s1, s0;
    reg serial_in_right;
    reg serial_in_left;
    wire [3:0] A;

    integer user_mode;
    integer user_bit;
    integer status; // Stores the return status of $fscanf to avoid task syntax errors

    custom_register uut (
        .clk(clk),
        .rst_n(rst_n),
        .s1(s1),
        .s0(s0),
        .serial_in_right(serial_in_right),
        .serial_in_left(serial_in_left),
        .A(A)
    );          // UNIT UNDER TEST INSTALLATION -> connects the testbench signals to hardware(main file's) signals

    always #5 clk = ~clk;    // chnages clock every 5ns

    initial begin
        $dumpfile("custom_register.vcd");
        $dumpvars(0, tb_custom_register);   // creates and maintians the .vcd file

        clk = 0;
        rst_n = 0;
        s1 = 0; s0 = 0;
        serial_in_right = 0;
        serial_in_left = 0;         //initial values are set to 0

        #10 rst_n = 1;
        $display("--------------------------------------------------");
        $display("Time=%0t | [RESET RELEASED] | Register Output A = %b", $time, A); // Accessing user inputs
        $display("--------------------------------------------------");

        forever begin               // Ineractive loop for getting input
            $display("\nSELECT MODE:");
            $display("  0 -> No Change (s1s0 = 00)");
            $display("  1 -> Complement Output (s1s0 = 01)");
            $display("  2 -> Shift Right (s1s0 = 10)");
            $display("  3 -> Shift Left (s1s0 = 11)");
            $display("  9 -> Exit Simulation");
            $write("Enter mode choice: ");

            status = $fscanf(32'h80000000, "%d", user_mode); // takes input

            if (user_mode == 9) begin
                $display("\nExiting Simulation...");
                $finish;
            end

            case (user_mode)        // cases to perform the operations
                0: begin
                    s1 = 0; s0 = 0;
                end
                1: begin
                    s1 = 0; s0 = 1;
                end
                2: begin
                    s1 = 1; s0 = 0;
                    $write("Enter bit to shift in from RIGHT (0 or 1): ");
                    status = $fscanf(32'h80000000, "%d", user_bit);
                    serial_in_right = user_bit[0];
                end
                3: begin
                    s1 = 1; s0 = 1;
                    $write("Enter bit to shift in from LEFT (0 or 1): ");
                    status = $fscanf(32'h80000000, "%d", user_bit);
                    serial_in_left = user_bit[0];
                end
                default: begin
                    $display("Invalid selection! Defaulting to hold mode.");
                    s1 = 0; s0 = 0;
                end
            endcase

            @(posedge clk);         // waits for the positive-edge of the clock
            #1;
            $display("--------------------------------------------------");
            $display("Clock edge triggered! Current Register Output A = %b", A);
            $display("--------------------------------------------------");
        end
    end

endmodule