# Automatic Railway Gate Controller

An FSMD (Finite State Machine with Datapath) implementation of an automatic railway gate controller in Verilog HDL.

## Features

- Detects train arrival and departure.
- Controls the barrier and warning signal.
- Detects pedestrian and obstacle hazards.
- Activates an emergency alert while a hazard is present.
- Implemented and verified using ModelSim.

## FSMD Architecture

- `datapath.v` tracks `train_present` and `hazard_present`.
- `fsm_controller.v` controls the gate states and output signals.
- `top_module.v` instantiates and interconnects the datapath and FSM controller.
- `train_tb.v` provides the clock and test scenarios.

```text
train_in / train_out
       |
       v
   datapath -------- train_present
     |   |                |
     |   +-- hazard_present
     v
fsm_controller
     |
     +-- barrier
     +-- warning_signal
     +-- emergency_alert
```

## FSM States

| State | Behavior |
|---|---|
| `IDLE` | Waiting for a train. |
| `TRAIN_APPROACHING` | Warning signal is enabled. |
| `BARRIER_CLOSING` | Barrier closes and warning remains active. |
| `TRAIN_PASSING` | Barrier remains closed while the train is present. |
| `BARRIER_OPENING` | Warning remains active while the barrier opens. |
| `EMERGENCY` | Barrier stays closed and emergency alert is active. |

## Files

- `datapath.v` - Datapath implementation.
- `fsm_controller.v` - FSM controller implementation.
- `top_module.v` - Top-level module.
- `train_tb.v` - ModelSim testbench.
- `screenshots/` - ModelSim console, waveform, and architecture screenshots.

## ModelSim Simulation

Compile and run in the ModelSim transcript:

```tcl
vlib work
vlog datapath.v fsm_controller.v top_module.v train_tb.v
vsim work.train_tb
add wave *
run -all
```

## Test Scenarios

1. Normal train crossing.
2. Pedestrian detection while the train is approaching.
3. Obstacle detection while the train is crossing.

The testbench prints the train and output states over time and is also configured for waveform viewing in ModelSim.

## Screenshots

### FSMD Architecture

![FSMD Architecture](screenshots/fsmd_architecture.jpeg)

### ModelSim Waveform

![ModelSim Waveform](screenshots/modelsim_waveform.png)

### ModelSim Console

![ModelSim Console](screenshots/modelsim_console.png)
