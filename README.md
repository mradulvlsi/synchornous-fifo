# Synchronous FIFO

A parameterized synchronous First-In-First-Out (FIFO) buffer written in Verilog, operating entirely within a single clock domain.

## Features

- Configurable depth and data width via parameters
- Full/empty flag generation using an extra-bit pointer-wrap technique — no separate fill counter required
- Structural overflow/underflow protection: writes are blocked while full, reads are blocked while empty
- Synchronous, active-high reset

## Block Diagram

```
                    ┌────────────────────────────┐
      din[15:0] ───►│                            │
          wtpin ───►│                            │
          rtpin ───►│         syncrofifo         │───► dout[15:0]
            clk ───►│     DEPTH = 8, DWIDTH = 16  │───► full
            rst ───►│                            │───► empty
                    └────────────────────────────┘
```

## Ports

| Port  | Direction | Width  | Description                      |
|-------|-----------|--------|-----------------------------------|
| clk   | input     | 1      | System clock                      |
| rst   | input     | 1      | Synchronous, active-high reset    |
| din   | input     | DWIDTH | Write data                        |
| wtpin | input     | 1      | Write enable                      |
| rtpin | input     | 1      | Read enable                       |
| dout  | output    | DWIDTH | Read data (registered)            |
| full  | output    | 1      | Asserted when the FIFO is full    |
| empty | output    | 1      | Asserted when the FIFO is empty   |

## Parameters

| Parameter | Default | Description                   |
|-----------|---------|--------------------------------|
| DEPTH     | 8       | Number of storage locations    |
| DWIDTH    | 16      | Data width in bits             |

## Design Details

**Pointer scheme** — Read and write pointers are `$clog2(DEPTH) + 1` bits wide, one bit more than needed to address the memory array. That extra MSB acts as a wrap flag, toggling each time a pointer rolls past the end of the buffer.

- `empty` is asserted when the full pointers, including the wrap bit, are equal.
- `full` is asserted when the lower address bits match (same physical slot) but the wrap bits differ — the write pointer has lapped the read pointer once.

This avoids needing a separate up/down fill counter to track FIFO occupancy.

**Reset** — Synchronous and active-high. Pointers and output data clear only on a rising clock edge while `rst` is asserted.

## Simulation

This repository currently contains the RTL design only. To elaborate or check syntax with a Verilog simulator such as Icarus Verilog:

```bash
iverilog -o sim_out "synchronous fifo dut.v"
```

*(This command gets simpler once the file is renamed — see suggestions.)*

A self-checking testbench (UVM: driver, monitor, scoreboard, functional coverage) is in progress — see Roadmap.



## Author

**Mradul Gupta**
RTL Design & Verification Engineer
