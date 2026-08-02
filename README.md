# 🏧 ATM Machine using Verilog HDL

A Finite State Machine (FSM)-based ATM Machine implemented using **Verilog HDL**. The system simulates essential ATM operations such as PIN verification, balance inquiry, cash withdrawal, and transaction completion through sequential state transitions.

---

## 📖 Overview

This project demonstrates the implementation of an ATM controller using digital logic and finite state machines. The controller verifies user credentials and processes banking operations while maintaining a structured transaction flow.

---

## ✨ Features

- PIN Authentication
- Balance Inquiry
- Cash Withdrawal
- FSM-based Design
- Modular Verilog Implementation
- Simulation and Functional Verification
- Testbench Included

---

## 🛠 Technologies Used

- Verilog HDL
- Xilinx ISE
- Digital Logic Design
- Finite State Machines (FSM)

---

## Project Structure

```text
src/
testbench/
simulation/
docs/
README.md
LICENSE
```

---

## Inputs

| Signal | Description |
|---------|-------------|
| clk | System Clock |
| reset | Reset System |
| pin | User PIN |
| operation | Selected ATM Operation |
| amount | Withdrawal Amount |

---

## Outputs

| Signal | Description |
|---------|-------------|
| balance | Current Balance |
| transaction_status | Success / Failure |
| cash_dispense | Cash Output |

---

## Simulation

![Waveform](simulation/waveform.png)

---

## Future Improvements

- PIN Change
- Deposit Function
- Mini Statement
- Multi-user Accounts
- Card Lock Feature

---

## Author

**Kavin Shah**
