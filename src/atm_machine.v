module atm_machine(
    input clk,
    input reset,

    input card_insert,
    input [3:0] pin,
    input [1:0] operation, //00 = Balance, 01 = Withdraw
    input [7:0] amount,

    output reg authenticated,
    output reg [7:0] balance,
    output reg cash_dispense,
    output reg transaction_done,
    output reg invalid_pin,
    output reg insufficient_balance
);

parameter CORRECT_PIN = 4'b1010;

parameter IDLE      = 3'd0,
          AUTH      = 3'd1,
          MENU      = 3'd2,
          BALANCE   = 3'd3,
          WITHDRAW  = 3'd4,
          COMPLETE  = 3'd5;

reg [2:0] state;

always @(posedge clk or posedge reset)
begin
    if(reset)
    begin
        state <= IDLE;
        balance <= 8'd100;
        authenticated <= 0;
        cash_dispense <= 0;
        transaction_done <= 0;
        invalid_pin <= 0;
        insufficient_balance <= 0;
    end

    else
    begin
        cash_dispense <= 0;
        transaction_done <= 0;

        case(state)

        IDLE:
        begin
            authenticated <= 0;
            invalid_pin <= 0;
            insufficient_balance <= 0;

            if(card_insert)
                state <= AUTH;
        end

        AUTH:
        begin
            if(pin == CORRECT_PIN)
            begin
                authenticated <= 1;
                state <= MENU;
            end
            else
            begin
                invalid_pin <= 1;
                state <= IDLE;
            end
        end

        MENU:
        begin
            case(operation)
                2'b00: state <= BALANCE;
                2'b01: state <= WITHDRAW;
                default: state <= MENU;
            endcase
        end

        BALANCE:
        begin
            transaction_done <= 1;
            state <= COMPLETE;
        end

        WITHDRAW:
        begin
            if(amount <= balance)
            begin
                balance <= balance - amount;
                cash_dispense <= 1;
            end
            else
            begin
                insufficient_balance <= 1;
            end

            transaction_done <= 1;
            state <= COMPLETE;
        end

        COMPLETE:
        begin
            authenticated <= 0;
            state <= IDLE;
        end

        default:
            state <= IDLE;

        endcase
    end
end

endmodule
