# Four-Port Packet Switch

A complete SystemVerilog project for the design, verification, and synthesis of a simplified four-port packet switch.

The switch receives packets from any of four input ports and forwards each packet to one or more output ports according to the packet target field. The project includes RTL implementation, constrained-random verification, reusable verification components, functional coverage, SystemVerilog assertions, synthesis constraints, and synthesized gate-level netlists.

## Project Overview

This project implements a four-port packet switch using SystemVerilog. It covers a full digital design flow:

1. RTL design
2. SystemVerilog verification
3. Assertion-based checking
4. Functional coverage
5. Synthesis preparation
6. Gate-level netlist generation

The design supports:

- Four input/output ports
- One-hot encoded source field
- Target-mask based routing
- 8-bit packet payload
- Single-destination packets
- Multicast packets
- Broadcast packets
- Input buffering using synchronous FIFOs
- Per-output Round-Robin arbitration
- Illegal packet dropping
- Multicast target sanitization
- Functional coverage collection
- SystemVerilog assertion binding
- Synthesis wrapper and timing constraints

## Packet Format

Each packet contains three fields:

| Field | Width | Description |
|---|---:|---|
| `source` | 4 bits | One-hot encoded source port |
| `target` | 4 bits | Destination port mask |
| `data` | 8 bits | Packet payload |

The packet format is:

```text
{source[3:0], target[3:0], data[7:0]}
```

## Port Encoding

| Port | Encoding |
|---|---|
| Port 0 | `4'b0001` |
| Port 1 | `4'b0010` |
| Port 2 | `4'b0100` |
| Port 3 | `4'b1000` |

## Packet Types

### Single-Destination Packet

A packet with exactly one destination bit set.

Example:

```systemverilog
source = 4'b0001; // Port 0
target = 4'b0010; // Port 1
```

A single-destination packet is dropped if the target is the same as the source.

### Multicast Packet

A packet with two or three destination bits set.

Example:

```systemverilog
source = 4'b0001; // Port 0
target = 4'b0110; // Port 1 and Port 2
```

If a multicast packet includes the source port in the target mask, the packet parser removes the source bit from the effective target mask.

### Broadcast Packet

A packet with all target bits set.

```systemverilog
target = 4'b1111;
```

Broadcast packets are forwarded to all four ports.

## RTL Design

The main RTL module is:

```text
switch_4port.sv
```

The switch RTL includes:

- Four external port interfaces
- One synchronous FIFO per input port
- Packet parsing and target-mask sanitization
- Pending destination masks for multicast and broadcast packets
- Per-output Round-Robin arbitration
- FSM-based routing
- One registered output stage per port

## Main FSM

The switch uses a four-state FSM:

| State | Description |
|---|---|
| `ST_IDLE` | Waits until at least one input FIFO contains data |
| `ST_RECV` | Reads available packets and prepares their pending destination masks |
| `ST_ROUTE` | Selects which input packet wins each output port using Round-Robin arbitration |
| `ST_SEND` | Sends granted packets to the output pipeline registers |

## RTL Files

| File | Description |
|---|---|
| `switch_4port.sv` | Main four-port switch RTL |
| `switch_port.sv` | One-cycle registered output stage |
| `packet_parser.sv` | Packet target validation and sanitization |
| `fifo_sync.sv` | Parameterized synchronous FIFO |
| `port_if.sv` | SystemVerilog port interface and verification BFM |
| `switch_4port_synth_top.sv` | Synthesis-friendly top-level wrapper |
| `timescale.sv` | Simulation timescale definition |

## Verification Environment

The verification environment is written in SystemVerilog without UVM. It uses object-oriented verification components and virtual interfaces.

## Verification Files

| File | Description |
|---|---|
| `packet_data.sv` | Packet class, constraints, packet types, and randomization |
| `packet_pkg.sv` | Package that includes the verification classes |
| `component_base.sv` | Base class for verification component hierarchy |
| `sequencer.sv` | Generates directed and constrained-random packets |
| `driver.sv` | Drives packets into the DUT through the virtual interface |
| `monitor.sv` | Samples output packets from the DUT |
| `agent.sv` | Contains sequencer, driver, and monitor |
| `packet_vc.sv` | Top-level verification component for one port |
| `checker.sv` | Scoreboard/checker for expected vs. actual packet behavior |
| `coverage_comp.sv` | Functional coverage for arbitration, backpressure, and reset-during-traffic |
| `switch_test.sv` | Full four-port DUT testbench |

## Verification Features

The testbench verifies:

- Correct single-destination routing
- Correct multicast routing
- Correct broadcast routing
- No unexpected packet duplication
- No packet corruption
- Illegal target handling
- Unicast-to-self drop behavior
- Multicast source-bit sanitization
- Concurrent traffic from all four ports
- Output contention
- Round-Robin arbitration behavior
- FIFO backpressure behavior
- Reset behavior during traffic

## Checker Behavior

The checker receives:

- Expected packets from the drivers
- Actual packets from the monitors

It compares:

- Source field
- Target field
- Data field
- Expected destination ports
- Actual output ports

The checker reports errors for:

- Unexpected packets
- Missing packets
- Corrupted packets
- Illegal loopback for non-broadcast packets
- Non-one-hot source fields
- Leftover expected packets at the end of simulation

A successful simulation should end with a checker pass message and zero pending expected packets.

## Functional Coverage

The project includes functional coverage for:

- Packet type
- Source port
- Effective target destination count
- Packet type vs. destination count
- Arbitration contention
- Round-Robin grant winners
- Round-Robin pointer values
- FIFO full/backpressure cases
- Reset during active traffic

## Assertions

The project includes SystemVerilog assertion bind files:

| File | Description |
|---|---|
| `switch_4port_sva_bind.sv` | Assertions for switch arbitration and pending-mask behavior |
| `fifo_sync_sva_bind.sv` | Assertions for FIFO count, full/empty flags, and pointer behavior |

## Synthesis Files

| File | Description |
|---|---|
| `switch_4port_synth_top.sv` | Synthesis wrapper with plain input/output ports |
| `switch_4port.sdc` | Timing constraints for synthesis |
| `switch_4port_synth_top_cg_off_gate.v` | Gate-level netlist without clock gating |
| `switch_4port_synth_top_cg_on_gate.v` | Gate-level netlist with clock gating |

The SDC file defines a default clock period of 10 ns:

```tcl
set CLK_PERIOD 10.0
create_clock -name clk -period $CLK_PERIOD [get_ports clk]
```

This corresponds to a target frequency of:

```text
frequency = 1 / 10 ns = 100 MHz
```

## Suggested Repository Structure

```text
.
├── rtl/
│   ├── fifo_sync.sv
│   ├── packet_parser.sv
│   ├── port_if.sv
│   ├── switch_4port.sv
│   ├── switch_port.sv
│   ├── switch_4port_synth_top.sv
│   └── timescale.sv
│
├── tb/
│   ├── packet_data.sv
│   ├── packet_pkg.sv
│   ├── component_base.sv
│   ├── sequencer.sv
│   ├── driver.sv
│   ├── monitor.sv
│   ├── agent.sv
│   ├── packet_vc.sv
│   ├── checker.sv
│   ├── coverage_comp.sv
│   └── switch_test.sv
│
├── sva/
│   ├── fifo_sync_sva_bind.sv
│   └── switch_4port_sva_bind.sv
│
├── synth/
│   ├── switch_4port.sdc
│   ├── switch_4port_synth_top_cg_off_gate.v
│   └── switch_4port_synth_top_cg_on_gate.v
│
├── docs/
│   └── Four-Port Switch Project.pdf
│
└── README.md
```

The files can also be kept in one directory, but this structure makes the repository easier to read.

## How to Run Simulation

The exact command depends on the simulator being used.

A typical compile order is:

1. `timescale.sv`
2. `packet_pkg.sv`
3. `port_if.sv`
4. RTL files
5. Coverage files
6. Assertion bind files
7. `switch_test.sv`

Example simulation flow:

```bash
vlog timescale.sv
vlog packet_pkg.sv
vlog port_if.sv
vlog fifo_sync.sv
vlog packet_parser.sv
vlog switch_port.sv
vlog switch_4port.sv
vlog coverage_comp.sv
vlog fifo_sync_sva_bind.sv
vlog switch_4port_sva_bind.sv
vlog switch_test.sv

vsim switch_test
run -all
```

Depending on the simulator, file order and command names may need small adjustments.

## How to Run Synthesis

Use the synthesis wrapper as the top-level module:

```text
switch_4port_synth_top
```

The wrapper exposes plain SystemVerilog ports instead of using the interface directly at the synthesis top level.

Use the SDC file:

```text
switch_4port.sdc
```

for clock and I/O timing constraints.

## Design Highlights

- Modular RTL design
- Parameterized constants
- Input FIFO buffering
- FSM-based control
- Per-output Round-Robin arbitration
- Packet parser for legal routing behavior
- Multicast and broadcast support
- Class-based SystemVerilog verification
- Reusable sequencer, driver, monitor, agent, and VC components
- Automated scoreboard/checker
- Functional coverage
- Assertion-based verification
- Synthesis-ready wrapper
- Gate-level netlists with and without clock gating

## Limitations

- The current implementation is configured for four ports.
- The verification environment is custom SystemVerilog and does not use UVM.
- Gate-level netlists depend on the synthesis library used in the original flow.
- Simulation commands may need adjustment depending on the simulator.

## Author

Bishara Rahhal


