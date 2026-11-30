module top_module(
    input in,
    input [1:0] state,
    output reg [1:0] next_state,
    output out);

    parameter A = 2'b00, B = 2'b01, C = 2'b10, D = 2'b11;

    // next-state logic: one line per table row
    always @(*) begin
        case (state)
            A: next_state = in ? B: A;
            B: next_state = in ? B : C;
            C: next_state = in? D: A;
            D: next_state = in? B:C;
        endcase
    end

    // output logic: Moore, so state only
    assign out = (state == D);

endmodule