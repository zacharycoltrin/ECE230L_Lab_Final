// Timer: Mod-60 downcounter with synchronous load
module timer(
    input clk,
    input rst,
    input en,
    input load,
    input [5:0] load_value,
    output [5:0] state
);

wire [5:0] q;

wire at_zero;
assign at_zero = ~q[0] & ~q[1] & ~q[2] & ~q[3] & ~q[4] & ~q[5];

wire [5:0] dec;
assign dec[0] = ~q[0];
assign dec[1] = q[1] ^ (~q[0]);
assign dec[2] = q[2] ^ (~q[0] & ~q[1]);
assign dec[3] = q[3] ^ (~q[0] & ~q[1] & ~q[2]);
assign dec[4] = q[4] ^ (~q[0] & ~q[1] & ~q[2] & ~q[3]);
assign dec[5] = q[5] ^ (~q[0] & ~q[1] & ~q[2] & ~q[3] & ~q[4]);

//muxes
wire [5:0] next_state;
assign next_state[0] =
    load ? load_value[0] :
    !en ? q[0] :
    at_zero ? q[0] :
    dec[0];

assign next_state[1] =
    load ? load_value[1] :
    !en ? q[1] :
    at_zero ? q[1] :
    dec[1];

assign next_state[2] =
    load ? load_value[2] :
    !en ? q[2] :
    at_zero ? q[2] :
    dec[2];

assign next_state[3] =
    load ? load_value[3] :
    !en ? q[3] :
    at_zero ? q[3] :
    dec[3];

assign next_state[4] =
    load ? load_value[4] :
    !en ? q[4] :
    at_zero ? q[4] :
    dec[4];

assign next_state[5] =
    load ? load_value[5] :
    !en ? q[5] :
    at_zero ? q[5] :
    dec[5];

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