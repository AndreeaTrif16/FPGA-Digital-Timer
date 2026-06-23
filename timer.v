module timer(
    input clk,
    input rst,
    input [2:0] command,
    output reg [9:0] address,
    output reg [5:0] min,
    output reg [5:0] sec
);
    localparam IDLE = 2'b00;
    localparam START_TIME = 2'b01;
    localparam PAUSED_KEEP_TIME = 2'b10;
    localparam PAUSED_RESET_TIME = 2'b11;

    reg [5:0] min_next, sec_next;
    reg [1:0] state, state_next;
    reg [9:0] address_next;
    reg flag_update_address;

    always @(posedge clk or negedge rst) begin
        if(rst == 0) begin
            min <= 0; sec <= 0; state <= IDLE; address <= 0; flag_update_address <= 0;
        end else begin
            min <= min_next; sec <= sec_next; state <= state_next; address <= address_next;
            
            if (state == START_TIME) 
                flag_update_address <= 0;
            else if ((state == PAUSED_KEEP_TIME || state == PAUSED_RESET_TIME) && 
                     (flag_update_address == 0) && (command != 3'b001))
                flag_update_address <= 1;
        end
    end

    always @(*) begin
        state_next = state; min_next = min; sec_next = sec; address_next = address;

        case(state)
            IDLE: if(command == 3'b001) state_next = START_TIME;
            START_TIME: begin
                if(sec == 59) begin
                    sec_next = 0;
                    if(min == 59) min_next = 0; else min_next = min + 1;
                end else sec_next = sec + 1;

                if(command == 3'b010) state_next = PAUSED_KEEP_TIME;
                else if(command == 3'b011) state_next = PAUSED_RESET_TIME;
            end
            PAUSED_KEEP_TIME: begin
                if(flag_update_address == 0) address_next = address + 1;
                if(command == 3'b001) state_next = START_TIME;
            end
            PAUSED_RESET_TIME: begin
                if(flag_update_address == 0) address_next = address + 1;
                if(command == 3'b001) begin state_next = START_TIME; min_next = 0; sec_next = 0; end
            end
        endcase
    end
endmodule