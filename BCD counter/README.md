# 🔢 BCD Counter Using Verilog

## 📌 Project Overview

This project implements a simple **BCD (Binary Coded Decimal) Counter** using Verilog HDL.

The counter counts from:

```text
0 → 1 → 2 → 3 → 4 → 5 → 6 → 7 → 8 → 9 → 0
```

The current BCD value is converted into a 7-segment display pattern and shown on a 7-segment display.

This is a beginner-level FPGA/Verilog project.

---

## 📁 Project Structure

```text
bcd-counter-verilog/
│
├── bcd_counter.v
├── bcd_counter_tb.v
└── README.md
```

### File Description

| File               | Description             |
| ------------------ | ----------------------- |
| `bcd_counter.v`    | Main Verilog RTL design |
| `bcd_counter_tb.v` | Simulation testbench    |
| `README.md`        | Project documentation   |

---

## 🎯 Features

* BCD counting from 0 to 9
* Automatic rollover from 9 to 0
* 7-segment display output
* Reset functionality
* Clock divider
* Verilog testbench
* RTL simulation

---

## 🔌 Input

| Signal  | Description       |
| ------- | ----------------- |
| `clk`   | System clock      |
| `reset` | Active-high reset |

---

## 📺 Output

| Signal     | Description               |
| ---------- | ------------------------- |
| `seg[6:0]` | 7-segment display control |

---

## ⚙️ Working Principle

The BCD counter uses a 4-bit register.

The valid BCD values are:

```text
0000 = 0
0001 = 1
0010 = 2
0011 = 3
0100 = 4
0101 = 5
0110 = 6
0111 = 7
1000 = 8
1001 = 9
```

When the counter reaches:

```text
1001
```

which represents decimal `9`, the next count becomes:

```text
0000
```

Therefore:

```text
0 → 1 → 2 → 3 → 4 → 5 → 6 → 7 → 8 → 9 → 0
```

---

## 🔢 7-Segment Decoder

The project uses a **common-anode 7-segment display**.

The segment outputs are active-low.

| Decimal | BCD    | `seg[6:0]` |
| ------: | ------ | ---------- |
|       0 | `0000` | `1000000`  |
|       1 | `0001` | `1111001`  |
|       2 | `0010` | `0100100`  |
|       3 | `0011` | `0110000`  |
|       4 | `0100` | `0011001`  |
|       5 | `0101` | `0010010`  |
|       6 | `0110` | `0000010`  |
|       7 | `0111` | `1111000`  |
|       8 | `1000` | `0000000`  |
|       9 | `1001` | `0010000`  |

---

## 🕐 Clock Divider

The FPGA clock usually operates at a much higher frequency than required for a visible counter.

Therefore, a clock divider is included.

For simulation, the testbench uses:

```verilog
.CLK_DIV(5)
```

This makes the counter change quickly during simulation.

For actual FPGA hardware, `CLK_DIV` should be changed according to the FPGA clock frequency and the desired counting speed.

---

## 🧪 Simulation

The testbench:

1. Generates a clock.
2. Applies reset.
3. Releases reset.
4. Allows the BCD counter to run.
5. Monitors the BCD value.
6. Monitors the 7-segment output.
7. Applies reset again.
8. Ends the simulation.

---

## 📊 Estimated Simulation Output

A typical simulation output will look similar to:

```text
Time=0 ns   | Reset=1 | BCD=0 | SEG=1000000
Time=20 ns  | Reset=0 | BCD=0 | SEG=1000000
Time=70 ns  | Reset=0 | BCD=1 | SEG=1111001
Time=120 ns | Reset=0 | BCD=2 | SEG=0100100
Time=170 ns | Reset=0 | BCD=3 | SEG=0110000
Time=220 ns | Reset=0 | BCD=4 | SEG=0011001
Time=270 ns | Reset=0 | BCD=5 | SEG=0010010
Time=320 ns | Reset=0 | BCD=6 | SEG=0000010
Time=370 ns | Reset=0 | BCD=7 | SEG=1111000
Time=420 ns | Reset=0 | BCD=8 | SEG=0000000
Time=470 ns | Reset=0 | BCD=9 | SEG=0010000
Time=520 ns | Reset=0 | BCD=0 | SEG=1000000
```

The exact timestamps can vary depending on simulator timing.

---

## 📈 Expected Result

The 7-segment display should continuously show:

```text
0
1
2
3
4
5
6
7
8
9
0
1
2
...
```

When the counter reaches `9`, it returns to `0`.

---

## 🔄 Reset Operation

When:

```text
reset = 1
```

the counter immediately returns to:

```text
BCD = 0000
```

and the 7-segment display shows:

```text
0
```

---

## 🎓 Learning Objectives

This project demonstrates:

* BCD representation
* Verilog counters
* Sequential logic
* Clock division
* 7-segment decoding
* Reset logic
* RTL simulation
* Testbench development

---

## 🚀 Possible Improvements

The project can be extended by adding:

* Up/down counting
* Start/stop button
* 2-digit BCD counter
* 4-digit counter
* Push-button control
* Stopwatch functionality
* Countdown functionality
* FPGA board implementation

---

## 🏁 Conclusion

The BCD Counter is a simple Verilog project that demonstrates how a binary-coded decimal counter can be implemented and displayed using a 7-segment display.

It is suitable for beginners learning **Verilog HDL, digital logic, RTL design, and FPGA programming**.
