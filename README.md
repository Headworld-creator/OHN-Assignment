# Verilog-Based Traffic Light Controller

## Project Overview

This project implements a traffic light controller for a two-road intersection using Verilog HDL. The controller coordinates the traffic signals on Road A and Road B so that only one road receives a green signal at a time.

The design is implemented as a **four-state Moore finite state machine (FSM)**. Each state determines the six traffic-light outputs, while a timing counter controls how long the controller remains in each state.

## Traffic-Light Sequence

The controller follows this repeating sequence:

| State | Road A | Road B | Duration |
|---|---|---|---:|
| `S0` | Green | Red | 10 seconds |
| `S1` | Yellow | Red | 3 seconds |
| `S2` | Red | Green | 10 seconds |
| `S3` | Red | Yellow | 3 seconds |
| Then | Returns to `S0` | | |

The state encodings are:

| State | Encoding |
|---|---|
| `S0` | `2'b00` |
| `S1` | `2'b01` |
| `S2` | `2'b10` |
| `S3` | `2'b11` |

The six output signals represent the red, yellow and green lamps for each road. The Moore FSM makes the outputs dependent on the current state.

## Main Features

- Two-road intersection control.
- Four-state Moore finite state machine.
- Six traffic-light output signals.
- Timed transitions between green and yellow phases.
- Configurable clock-frequency parameter, `CLK_FREQ_HZ`.
- Default clock-frequency setting of 50 MHz.
- Synchronous, active-high reset.
- State sequence prevents both roads from being green simultaneously.

## Design Operation

1. When reset is asserted, the controller is synchronously returned to its initial state, `S0`.
2. In `S0`, Road A is green while Road B is red.
3. When the green interval expires, the FSM advances to `S1`, where Road A changes to yellow and Road B remains red.
4. After the yellow interval, the FSM advances to `S2`. Road A becomes red and Road B becomes green.
5. When Road B's green interval expires, the FSM advances to `S3`. Road B changes to yellow while Road A remains red.
6. After the final yellow interval, the controller returns to `S0` and repeats the sequence.

The timing counter uses the configured clock frequency to determine the number of clock cycles corresponding to each signal interval. The default `CLK_FREQ_HZ` value is 50,000,000 (50 MHz). For simulation, the testbench instantiates the design with a reduced clock-frequency parameter so that the timing intervals can be observed more conveniently.

## Project Structure

The following is the intended repository organization. If your actual folders or filenames differ, update the paths below to match the files committed to the repository.

```text
Traffic-Light-Controller/
├── src/
│   └── design.sv
├── testbench/
│   └── traffic_light_tb.v
├── docs/
│   └── Traffic_Light_Controller_Completed_Report.pdf
├── simulation/
│   └── waveform.png
├── README.md
└── .gitignore
```

- `src/traffic_light.v` — Verilog source containing the traffic-light controller module.
- `testbench/traffic_light_tb.v` — testbench used to provide the clock and reset and observe the controller outputs.
- `docs/` — project report and other supporting documentation.
- `simulation/` — simulation evidence, such as a waveform image, if generated and included.

## Requirements

To compile and run the simulation locally, install:

- **Icarus Verilog** — Verilog compiler and simulator.
- **GTKWave (optional)** — waveform viewer, if waveform output is generated.

The testbench uses a 10 ns clock period (`always #5 clk = ~clk`) and instantiates the controller with `CLK_FREQ_HZ` set to 10 for simulation. The design itself uses a default `CLK_FREQ_HZ` of 50 MHz.

## Running the Simulation

Run the following commands from the repository's root directory, assuming the folder structure shown above.

### 1. Compile

```bash
iverilog -g2012 -o traffic_light_sim src/traffic_light.v testbench/traffic_light_tb.v
```

### 2. Execute

```bash
vvp traffic_light_sim
```

The testbench uses `$monitor` to display changes in the simulation time, state-related outputs and traffic-light signals in the terminal. Check the testbench source for the exact signals included in its monitor statement.

If your testbench or source filenames are different, replace the paths in the compile command with the actual filenames.

## Testing

The design is tested using a Verilog testbench. The testbench provides a clock signal, applies the active-high reset and observes the controller's outputs as the FSM progresses.

The main behaviours to verify are:

- Reset places the controller in the initial state.
- Road A is green while Road B is red in `S0`.
- Road A changes to yellow while Road B remains red in `S1`.
- Road B becomes green while Road A is red in `S2`.
- Road B changes to yellow while Road A remains red in `S3`.
- The controller returns to `S0` and repeats the sequence.
- Both roads are never green at the same time.

The testbench's simulation duration must be long enough to observe the transitions being tested. A terminal `$monitor` output is useful for checking signal changes; a waveform screenshot should only be included as evidence if it was actually generated from the simulation.

## Reset and Clock

- **Clock:** The FSM changes state on the rising edge of the clock.
- **Reset:** Synchronous and active-high.
- **Clock-frequency parameter:** `CLK_FREQ_HZ`, with a default value of 50 MHz.

For hardware use, the parameter should match the actual input clock frequency. For simulation, a smaller value can be passed when instantiating the module in the testbench.

## Limitations and Possible Improvements

This project models a basic two-road traffic intersection. It does not include pedestrian crossing control, vehicle detection sensors, emergency-vehicle priority, adaptive traffic timing or coordination with other intersections. These features could be added in future versions.

## Contributors

Add or retain the project members' names here exactly as they appear on the project report.

## Academic Note

This project was developed as an academic exercise to demonstrate the application of Verilog HDL, finite state machines, sequential logic and simulation in the design of a digital traffic-light control system.
