module custom_register (
    input wire clk,
    input wire rst_n,
    input wire s1, s0,
    input wire serial_in_right,
    input wire serial_in_left,
    output reg [3:0] A
);

    wire [3:0] D;		// Declres internal wire vector to connect the mux to each D flip flop

    assign D[3] = (s1 == 1'b0 && s0 == 1'b0) ? A[3] :
                  (s1 == 1'b0 && s0 == 1'b1) ? ~A[3] :
                  (s1 == 1'b1 && s0 == 1'b0) ? serial_in_right :
                  A[2];

    assign D[2] = (s1 == 1'b0 && s0 == 1'b0) ? A[2] :
                  (s1 == 1'b0 && s0 == 1'b1) ? ~A[2] :
                  (s1 == 1'b1 && s0 == 1'b0) ? A[3] :
                  A[1];

    assign D[1] = (s1 == 1'b0 && s0 == 1'b0) ? A[1] :
                  (s1 == 1'b0 && s0 == 1'b1) ? ~A[1] :
                  (s1 == 1'b1 && s0 == 1'b0) ? A[2] :
                  A[0];

    assign D[0] = (s1 == 1'b0 && s0 == 1'b0) ? A[0] :
                  (s1 == 1'b0 && s0 == 1'b1) ? ~A[0] :
                  (s1 == 1'b1 && s0 == 1'b0) ? A[1] :
                  serial_in_left;			//operation declaratoin

    always @(posedge clk or negedge rst_n) begin	// triggered when posotive clock edge is triggered or on RESET
        if (!rst_n)
            A <= 4'b0000;		// asynchronously clearls all the bits
        else
            A <= D;		// non-blocking assignment of the flip flop values to A -> simultaneous updation
    end

endmodule