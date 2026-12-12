
# 🚗 Driver Drowsiness Detection System using Verilog HDL

## 📌 Project Overview

The **Driver Drowsiness Detection System** is a digital design project implemented using Verilog HDL. It monitors eye closure duration using a timer and a Finite State Machine (FSM) to detect potential driver drowsiness and generate an alert signal.

The project focuses on modular RTL design and functional verification using Vivado simulation.

## ✨ Features

- Eye closure duration monitoring
- Timer-based blink detection
- FSM-based drowsiness detection
- Modular Verilog RTL architecture
- Alert signal generation
- Functional verification using testbench simulation

## 🛠️ Technologies Used

- **HDL:** Verilog
- **Design Tool:** Xilinx Vivado
- **Verification:** Behavioral Simulation
- **Hardware Target:** FPGA

## 📂 Project Structure

```text
Driver-Drowsiness-Detection/
│
├── blink_timer.v
├── drowsy_fsm.v
├── top_module.v
├── tb_top_module.v
└── README.md
```

## ⚙️ Module Description

| File | Description |
|---|---|
| `blink_timer.v` | Measures the duration of eye closure using a counter. |
| `drowsy_fsm.v` | Implements the FSM logic for drowsiness detection. |
| `top_module.v` | Integrates the timer and FSM modules. |
| `tb_top_module.v` | Testbench for verifying the system functionality. |

## 🔄 Working Principle

1. The system receives an eye closure input.
2. The blink timer measures the duration of eye closure.
3. The FSM evaluates the measured duration.
4. If the eye closure exceeds the defined threshold, drowsiness is detected.
5. An alert signal is generated to indicate the detected condition.

## ▶️ Simulation

The project can be simulated using Xilinx Vivado.

1. Create a new RTL project in Vivado.
2. Add the Verilog source files.
3. Add `tb_top_module.v` as the simulation source.
4. Run Behavioral Simulation.
5. Observe the waveform to verify the timer, FSM states, and alert output.

## 📊 Expected Result

The system distinguishes between normal eye blinking and prolonged eye closure based on the configured timer threshold.

- **Normal eye closure:** No drowsiness alert.
- **Prolonged eye closure:** Drowsiness alert activated.

## 🚀 Future Enhancements

- Real-time eye detection using a camera.
- Integration with AI-based drowsiness detection.
- FPGA hardware implementation with LED or buzzer alert.
- Automotive safety system integration.

## 👩‍💻 Author

**Poojitha MR**

Electronics and Communication Engineering  
JSS Academy of Technical Education, Bengaluru

---

⭐ If you find this project interesting, feel free to explore the repository!
