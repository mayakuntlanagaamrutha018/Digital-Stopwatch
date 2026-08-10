# ⏱️ Digital Stopwatch Using Verilog

## 📌 Project Overview

This project implements a simple **Digital Stopwatch using Verilog HDL**.

The stopwatch uses:

* START button
* STOP button
* RESET button
* 2-digit 7-segment display

The stopwatch counts from:

```text
00 → 01 → 02 → 03 → ... → 58 → 59 → 00
```

The project is designed for beginners learning Verilog HDL, RTL design, FPGA development, and simulation.

---

## 📁 Project Structure

```text
digital-stopwatch-verilog/
│
├── digital_stopwatch.v
├── digital_stopwatch_tb.v
└── README.md
```

### File Description

| File                     | Description              |
| ------------------------ | ------------------------ |
| `digital_stopwatch.v`    | Main Verilog RTL design  |
| `digital_stopwatch_tb.v` | Testbench for simulation |
| `README.md`              | Project documentation    |

---

## 🎯 Features

* Start the stopwatch
* Stop/pause the stopwatch
* Continue from the paused value
* Reset the stopwatch to `00`
* Display seconds using a 7-segment display
* Automatic rollover from `59` to `00`

---

## 🔌 Inputs

| Signal  | Description                 |
| ------- | --------------------------- |
| `clk`   | System clock                |
| `reset` | Resets stopwatch to `00`    |
| `start` | Starts or resumes stopwatch |
| `stop`  | Stops/pause stopwatch       |

---

## 📺 Outputs

| Signal     | Description                 |
| ---------- | --------------------------- |
| `seg[6:0]` | Controls 7-segment segments |
| `an[3:0]`  | Selects display digits      |

Only two of the four available display positions are used.

---

## ⚙️ Working Principle

### 1. Reset

When:

```text
reset = 1
```

the stopwatch is initialized:

```text
00
```

and the stopwatch is stopped.

---

### 2. Start

When the `start` button is pressed:

```text
running = 1
```

The stopwatch begins counting.

Example:

```text
00 → 01 → 02 → 03 → 04 → 05 → ...
```

---

### 3. Stop

When the `stop` button is pressed:

```text
running = 0
```

The stopwatch stops at its current value.

For example:

```text
00 → 01 → 02 → 03 → 04
                       ↓
                     STOP
                       ↓
                       04
```

The displayed value remains `04`.

---

### 4. Resume

Pressing `start` again continues from the previous value.

```text
04
 ↓
START
 ↓
05 → 06 → 07 → 08 → ...
```

---

### 5. Automatic Rollover

When the stopwatch reaches `59`:

```text
57 → 58 → 59 → 00 → 01 → ...
```

---

## 🔢 7-Segment Decoder

The design uses a common-anode 7-segment display.

The outputs are active-low.

| Number | `seg[6:0]` |
| -----: | ---------- |
|      0 | `1000000`  |
|      1 | `1111001`  |
|      2 | `0100100`  |
|      3 | `0110000`  |
|      4 | `0011001`  |
|      5 | `0010010`  |
|      6 | `0000010`  |
|      7 | `1111000`  |
|      8 | `0000000`  |
|      9 | `0010000`  |

---

## 🔄 Display Multiplexing

The two digits are rapidly selected using:

```text
1110 → 1101 → 1110 → 1101 → ...
```

The first digit represents the tens value and the second digit represents the units value.

For example:

```text
Seconds = 25
```

The display shows:

```text
┌─────┐ ┌─────┐
│  2  │ │  5  │
└─────┘ └─────┘
```

---

## 🧪 Simulation

The testbench generates a clock with a period of:

```text
10 ns
```

The testbench uses:

```verilog
.CLK_DIV(5)
```

This value is intentionally small so that the stopwatch advances quickly during simulation.

For a real FPGA, `CLK_DIV` should be changed according to the FPGA's clock frequency.

---

## 📊 Estimated Simulation Output

A typical simulation can produce output similar to:

```text
Time=0 ns   | Reset=1 | Start=0 | Stop=0 | Running=0 | Seconds=00
Time=20 ns  | Reset=0 | Start=0 | Stop=0 | Running=0 | Seconds=00
Time=30 ns  | Reset=0 | Start=1 | Stop=0 | Running=1 | Seconds=00
Time=80 ns  | Reset=0 | Start=0 | Stop=0 | Running=1 | Seconds=01
Time=130 ns | Reset=0 | Start=0 | Stop=0 | Running=1 | Seconds=02
Time=180 ns | Reset=0 | Start=0 | Stop=0 | Running=1 | Seconds=03
Time=230 ns | Reset=0 | Start=0 | Stop=0 | Running=1 | Seconds=04
Time=290 ns | Reset=0 | Start=0 | Stop=1 | Running=0 | Seconds=05
Time=390 ns | Reset=0 | Start=1 | Stop=0 | Running=1 | Seconds=05
Time=440 ns | Reset=0 | Start=0 | Stop=0 | Running=1 | Seconds=06
Time=490 ns | Reset=0 | Start=0 | Stop=0 | Running=1 | Seconds=07
Time=550 ns | Reset=1 | Start=0 | Stop=0 | Running=0 | Seconds=00
```

The exact timestamps can vary depending on simulation scheduling.

---

## 📈 Expected Simulation Sequence

```text
RESET
  ↓
00
  ↓
START
  ↓
01
  ↓
02
  ↓
03
  ↓
04
  ↓
05
  ↓
STOP
  ↓
05
  ↓
START
  ↓
06
  ↓
07
  ↓
08
  ↓
...
```

---

## 💻 Expected Hardware Operation

The final hardware should behave as follows:

```text
             START
               │
               ▼
        ┌─────────────┐
        │  Stopwatch  │
        └──────┬──────┘
               │
               ▼
          00 → 01 → 02
               │
              STOP
               │
               ▼
               02
               │
             START
               │
               ▼
          03 → 04 → 05
```

Pressing RESET at any time returns the display to:

```text
00
```

---

## 🎓 Learning Objectives

This project demonstrates:

* Verilog HDL
* Sequential logic
* Registers
* Counters
* Clock division
* Start/stop control
* Reset logic
* 7-segment decoding
* Display multiplexing
* Testbench development
* RTL simulation

---

## 🚀 Possible Improvements

The project can be extended to include:

1. Minutes and seconds (`MM:SS`)
2. Hundredths of a second
3. Lap-time functionality
4. Push-button debouncing
5. Buzzer
6. Multiple stopwatch modes
7. 4-digit or 6-digit display
8. FPGA board implementation

---

## 🏁 Conclusion

The Digital Stopwatch is a simple and practical Verilog project demonstrating how sequential logic, counters, control inputs, and 7-segment displays can be combined.

The stopwatch supports **START, STOP, RESUME, and RESET operations** and is suitable for beginners learning FPGA and Verilog design.
