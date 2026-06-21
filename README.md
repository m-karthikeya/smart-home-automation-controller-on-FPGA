# Smart Home Automation Controller on FPGA (RTL Design and Verification)

## Project Overview
This project implements a digital smart home automation controller in Verilog. It simulates a hardware-based edge computing controller that processes inputs from environmental sensors (motion, light, temperature) and manual user overrides to control household appliances. The design incorporates a Moore Finite State Machine (FSM) to manage a secure, multi-state home alarm system.

## Tech Stack and Tools
* Hardware Description Language: Verilog (RTL)
* Compilation and Simulation: Icarus Verilog
* Waveform Analysis: GTKWave
* Concepts Demonstrated: Sequential and Combinational Logic, Priority Encoders, FSM Design, Hardware Assertions, and Testbench Verification.

## Repository Structure
```text
Smart-Home-RTL-Controller/
|-- hardware_logic/
|   `-- smart_home_ctrl.v
|-- images/
|   |-- RTL_Hardware_Verification_Log.png
|   `-- Simulation_Timing_Waveforms.png
|-- simulation/
|   |-- .gitkeep
|   `-- smart_home.vvp (Git Ignored)
|-- testbenches/
|   `-- smart_home_tb.v
|-- waveforms/
|   |-- .gitkeep
|   `-- smart_home.vcd (Git Ignored)
|-- .gitignore
`-- README.md

```

## System Architecture

The controller utilizes a priority-based routing architecture:

1. Global Reset: Highest priority hardware override to ensure system safety.
2. Manual User Override: Allows human inputs to bypass automated sensor logic.
3. FSM Security System: Evaluates intrusion sensors independently to trigger state-based alarms (Disarmed, Armed, Alarm).
4. Combinational Automation: Manages lighting and HVAC based on real-time environmental thresholds.

## How to Simulate Locally

Ensure Icarus Verilog and GTKWave are installed and added to your system PATH.

1. Clone the repository:

```bash
git clone [https://github.com/m-karthikeya/Smart-Home-RTL-Controller.git](https://github.com/m-karthikeya/Smart-Home-RTL-Controller.git)
cd Smart-Home-RTL-Controller

```

2. Compile the Verilog RTL and Testbench:

```bash
iverilog -o simulation/smart_home.vvp hardware_logic/smart_home_ctrl.v testbenches/smart_home_tb.v

```

3. Run the Simulation (Generates terminal assertions and VCD file):

```bash
vvp simulation/smart_home.vvp

```

4. View the Timing Waveforms:

```bash
gtkwave waveforms/smart_home.vcd

```

## Visual Showcase

**1. RTL Hardware Verification Log**
The testbench is designed as an automated validation suite. It applies specific input stimulus vectors across different clock cycles, verifies the sequential transitions, and checks the RTL module's output vector against the expected truth table to generate a hardware assertion log.

![RTL Hardware Verification Log](images/RTL_Hardware_Verification_Log.png)

**2. Simulation Timing Waveforms**
The generated GTKWave output demonstrates the synchronous behavior of the hardware architecture. The visual hierarchy explicitly groups the 100MHz system clock, physical sensor inputs, sequential FSM state transitions, expected test vectors, and the final logic gate outputs.

![Simulation Timing Waveforms](images/Simulation_Timing_Waveforms.png)

## Future Scope

* Hardware Implementation: Synthesizing the RTL design using synthesis tools (such as Xilinx Vivado or open-source Yosys) for physical deployment onto an FPGA development board.
* Input Debouncing: Developing hardware debounce logic modules for the manual override switches to eliminate mechanical contact bounce in a physical environment.
* Protocol Integration: Upgrading the sensor input architecture to support standard serial protocols like I2C or SPI, allowing for integration with precise digital temperature and ambient light sensors.
* Power Optimization: Implementing clock gating within the sequential logic and FSM to systematically minimize dynamic power dissipation during idle energy-saving states.