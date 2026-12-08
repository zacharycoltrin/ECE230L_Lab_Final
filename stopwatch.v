// StopWatch: Modulo-60 Counter
module stopwatch(
    input clk,
    input rst,
    input en,
    output [5:0] state
);

wire [5:0] q;
wire [5:0] inc;
wire c1, c2, c3, c4, c5, c6;

wire at59;
assign at59 = q[5] & q[4] & q[3] & ~q[2] & q[1] & q[0];

//full adders
full_adder fa0(
    .A(q[0]),
    .B(1'b1),
    .Cin(1'b0),
    .Y(inc[0]),
    .Cout(c1)
);

full_adder fa1(
    .A(q[1]),
    .B(1'b0),
    .Cin(c1),
    .Y(inc[1]),
    .Cout(c2)
);

full_adder fa2(
    .A(q[2]),
    .B(1'b0),
    .Cin(c2),
    .Y(inc[2]),
    .Cout(c3)
);

full_adder fa3(
    .A(q[3]),
    .B(1'b0),
    .Cin(c3),
    .Y(inc[3]),
    .Cout(c4)
);

full_adder fa4(
    .A(q[4]),
    .B(1'b0),
    .Cin(c4),
    .Y(inc[4]),
    .Cout(c5)
);

full_adder fa5(
    .A(q[5]),
    .B(1'b0),
    .Cin(c5),
    .Y(inc[5]),
    .Cout(c6)
);

//muxes
wire [5:0] next_state;
assign next_state[0] =
    !en ? q[0] :
    at59 ? 1'b0 :
    inc[0];

assign next_state[1] =
    !en ? q[1] :
    at59 ? 1'b0 :
    inc[1];

assign next_state[2] =
    !en ? q[2] :
    at59 ? 1'b0 :
    inc[2];

assign next_state[3] =
    !en ? q[3] :
    at59 ? 1'b0 :
    inc[3];

assign next_state[4] =
    !en ? q[4] :
    at59 ? 1'b0 :
    inc[4];

assign next_state[5] =
    !en ? q[5] :
    at59 ? 1'b0 :
    inc[5];
  
//dffs
dff ff0(
    .Default(1'b0),
    .D(next_state[0]),
    .clk(clk),
    .reset(rst),
    .Q(q[0])
);

dff ff1(
    .Default(1'b0),
    .D(next_state[1]),
    .clk(clk),
    .reset(rst),
    .Q(q[1])
);

dff ff2(
    .Default(1'b0),
    .D(next_state[2]),
    .clk(clk),
    .reset(rst),
    .Q(q[2])
);

dff ff3(
    .Default(1'b0),
    .D(next_state[3]),
    .clk(clk),
    .reset(rst),
    .Q(q[3])
);

dff ff4(
    .Default(1'b0),
    .D(next_state[4]),
    .clk(clk),
    .reset(rst),
    .Q(q[4])
);

dff ff5(
    .Default(1'b0),
    .D(next_state[5]),
    .clk(clk),
    .reset(rst),
    .Q(q[5])
);

assign state = q;

endmodule