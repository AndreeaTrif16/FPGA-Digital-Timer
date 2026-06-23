module top(
    input clk,
    input rst,
    input [2:0] command,
    output [7:0] hex0,
    output [7:0] hex1,
    output [7:0] hex2,
    output [7:0] hex3,
    output [9:0] leds
);
    wire clk_1Hz;
    wire [5:0] min_cur, sec_cur;
    wire [7:0] min_bcd, sec_bcd;
    wire [9:0] addr_wire;

    // --- 1. DIVIZOR ---
    clk_div #(.N(25000000)) div0 (
        .clk(clk),
        .rst(rst),
        .clocks_divided(clk_1Hz)
    );

    // --- 2. TIMER ---
    timer t0 (
        .clk(clk_1Hz),
        .rst(rst),
        .command(command),
        .address(addr_wire),
        .min(min_cur),
        .sec(sec_cur)
    );


    // --- 4. CONVERSIE ---
    bin2bcd min_conv (.val_in(min_cur), .val_bcd(min_bcd));
    bin2bcd sec_conv (.val_in(sec_cur), .val_bcd(sec_bcd));

    // --- 5. AFISAJE ---
    hex h0 (.in(sec_bcd[3:0]), .out(hex0));
    hex h1 (.in(sec_bcd[7:4]), .out(hex1));
    hex h2 (.in(min_bcd[3:0]), .out(hex2));
    hex h3 (.in(min_bcd[7:4]), .out(hex3));

    // LED-urile vor arata in continuare "numarul" salvarii (adresa)
    assign leds = addr_wire; 

endmodule
