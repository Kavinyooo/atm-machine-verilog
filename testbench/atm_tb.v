`timescale 1ns/1ps

module atm_tb;

reg clk;
reg reset;
reg card_insert;
reg [3:0] pin;
reg [1:0] operation;
reg [7:0] amount;

wire authenticated;
wire [7:0] balance;
wire cash_dispense;
wire transaction_done;
wire invalid_pin;
wire insufficient_balance;

atm_machine uut(
    .clk(clk),
    .reset(reset),
    .card_insert(card_insert),
    .pin(pin),
    .operation(operation),
    .amount(amount),
    .authenticated(authenticated),
    .balance(balance),
    .cash_dispense(cash_dispense),
    .transaction_done(transaction_done),
    .invalid_pin(invalid_pin),
    .insufficient_balance(insufficient_balance)
);

always #5 clk = ~clk;

initial
begin
    clk = 0;
    reset = 1;
    card_insert = 0;
    pin = 0;
    operation = 0;
    amount = 0;

    #10;
    reset = 0;

    //------------------------------
    // Test 1 : Correct PIN & Balance Inquiry
    //------------------------------
    #10;
    card_insert = 1;
    pin = 4'b1010;
    operation = 2'b00;

    #20;
    card_insert = 0;

    //------------------------------
    // Test 2 : Correct PIN & Withdraw ₹20
    //------------------------------
    #40;
    card_insert = 1;
    pin = 4'b1010;
    operation = 2'b01;
    amount = 20;

    #20;
    card_insert = 0;

    //------------------------------
    // Test 3 : Insufficient Balance
    //------------------------------
    #40;
    card_insert = 1;
    pin = 4'b1010;
    operation = 2'b01;
    amount = 200;

    #20;
    card_insert = 0;

    //------------------------------
    // Test 4 : Wrong PIN
    //------------------------------
    #40;
    card_insert = 1;
    pin = 4'b1111;
    operation = 2'b00;

    #20;
    card_insert = 0;

    #100;
    $finish;
end

initial
begin
    $monitor("Time=%0t State: Auth=%b Balance=%d Cash=%b Done=%b InvalidPIN=%b Insufficient=%b",
        $time,
        authenticated,
        balance,
        cash_dispense,
        transaction_done,
        invalid_pin,
        insufficient_balance);
end

endmodule
