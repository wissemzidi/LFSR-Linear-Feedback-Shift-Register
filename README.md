# 8-Bit LFSR Register Implementation in VHDL (Basys 3 FPGA)

Design, functional simulation, and hardware implementation of an 8-bit **Linear Feedback Shift Register (LFSR)** in VHDL, deployed on a **Digilent Basys 3 (Xilinx Artix-7)** FPGA board using **Xilinx Vivado**.

---

## LFSR Architecture

The implemented register is an 8-bit LFSR defined by the characteristic polynomial:

$$P(x) = 1 + x^3 + x^8$$

![8-Bit LFSR Architectural Schematic](schematic.png)

### Operating Principle

- **Linear Feedback**: The bit shifted into the first flip-flop is computed via an **Exclusive OR (XOR)** operation applied to the register taps corresponding to the $x^3$ and $x^8$ terms.
- **Periodicity**: The generated pseudo-random sequence is periodic with a maximum theoretical period of $T \le 2^L - 1$ (up to $255$ states for $L = 8$).
- **Initialization via `START`** (active-low `Set` and `Reset` inputs):
  - **`START = '0'`**: Forces `Set = '1'` and `Reset = '0'` on the first flip-flop, and `Set = '0'` / `Reset = '1'` on the remaining 7 flip-flops. This loads the initial state **`11111110`**, preventing the all-zero lockup state (`00000000`).
  - **`START = '1'`**: Forces all `Set` and `Reset` inputs to `'1'`, enabling normal shifting on every rising edge of `CLK`.

---

## Project Structure

```text
.
├── docs/
│   └── lfsr_schematic.png       # 8-bit LFSR architectural schematic
├── src/
│   ├── DFF_RAZ.vhd              # D Flip-Flop (rising-edge, active-low synchronous reset)
│   ├── DFF_RS.vhd               # D Flip-Flop (rising-edge, active-low asynchronous Set/Reset)
│   └── LFSR.vhd                 # 8-bit LFSR register (instantiating 8 DFF_RS blocks)
├── sim/
│   ├── DFF_RS_TB.vhd            # TestBench for the DFF_RS flip-flop
│   └── LFSR_TB.vhd              # TestBench for the 8-bit LFSR (> 30,000 ns)
├── constraints/
│   └── IO_Constraints.xdc       # Basys 3 pin mapping and clock constraints
└── README.md
```

---

## VHDL Modules

### 1. D Flip-Flops

| File | Entity | Ports | Behavior |
| :--- | :--- | :--- | :--- |
| `DFF_RAZ.vhd` | `DFF_RAZ` | `D`, `CLK`, `RAZ`, `Q`, `Qn` | Triggered on the rising edge of `CLK` with an active-low (`'0'`) synchronous reset (`RAZ`). |
| `DFF_RS.vhd` | `DFF_RS` | `D`, `Set`, `Reset`, `CLK`, `Q`, `Qn` | Triggered on the rising edge of `CLK` with active-low (`'0'`) asynchronous `Set` and `Reset` inputs. |

### 2. LFSR Register (`LFSR.vhd`)

```vhdl
entity LFSR is
    Port (
        CLK   : in  STD_LOGIC;
        START : in  STD_LOGIC;
        S     : out STD_LOGIC_VECTOR (7 downto 0)
    );
end LFSR;
```

The register instantiates eight `DFF_RS` flip-flops in cascade (using a VHDL `generate` statement) connected to the XOR feedback loop.

---

## Simulation & Verification (TestBench)

1. **`DFF_RS_TB.vhd`**: Verifies asynchronous `Set_TB` and `Reset_TB` behavior alongside `D_TB` capture on the rising edge of `CLK_TB` (`50 ns` half-period).
2. **`LFSR_TB.vhd`**: Validates initialization via `START_TB` and runs for an interval exceeding **`30,000 ns`** ($> 256 \times T_{\text{CLK}}$) to observe the full cycle and count the number of unique pseudo-random states generated.

---

## Optimization: Maximum-Length Sequence

Because $P(x) = 1 + x^3 + x^8$ is not primitive over $GF(2)$, its period is shorter than the maximum $255$ states. To achieve a maximum-length sequence ($2^8 - 1 = 255$), a degree-8 primitive polynomial can be computed in **MATLAB** using:

```matlab
primpoly(8)
```

Updating the XOR feedback taps in `LFSR.vhd` to match a primitive polynomial (for example, $P(x) = 1 + x^2 + x^3 + x^4 + x^8$) achieves the full 255-state cycle.

---

## Basys 3 FPGA Deployment (Vivado)

### Prerequisites
- **Xilinx Vivado**
- **Digilent Basys 3** (Artix-7) FPGA board and micro-USB cable
- Master constraints reference: [`Basys-3-Master.xdc`](https://github.com/Digilent/digilent-xdc/blob/master/Basys-3-Master.xdc)

### Implementation Steps

1. Open the project in **Vivado** and inspect the design via **RTL Analysis → Open Elaborated Design**.
2. Assign `CLK`, `START`, and `S[7:0]` to the Basys 3 clock, switch/button, and 8 LEDs in `IO_Constraints.xdc` (ensuring clock properties are properly defined per the master `.xdc` file).
3. Run **Generate Bitstream** under **Program and Debug** to synthesize, implement, and generate `LFSR.bit` inside `*.runs/impl_1/`.
4. Connect the **Basys 3** board, open **Hardware Manager → Open Target → Auto Connect**, then click **Program Device** and load `LFSR.bit`.
5. Observe the pseudo-random sequence directly on the board's 8 LEDs.

---

## Tools Used

- **VHDL** (RTL design & TestBenches)
- **Xilinx Vivado** (simulation, synthesis, implementation, bitstream generation)
- **Digilent Basys 3** (target FPGA hardware)
- **MATLAB** (`primpoly` for primitive polynomial selection)
