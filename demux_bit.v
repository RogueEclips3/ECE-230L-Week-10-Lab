module demux_bit(
    input In,
    input [1:0] Sel,
    output reg Y1, reg Y2, reg Y3, reg Y4
);

    always @(*) begin
        case (Sel)
            2'b00: {Y4, Y3, Y2, Y1} <= {1'b0, 1'b0, 1'b0, In};
            2'b01: {Y4, Y3, Y2, Y1} <= {1'b0, 1'b0, In, 1'b0};
            2'b10: {Y4, Y3, Y2, Y1} <= {1'b0, In, 1'b0, 1'b0};
            2'b11: {Y4, Y3, Y2, Y1} <= {In, 1'b0, 1'b0, 1'b0};
        endcase
    end

endmodule