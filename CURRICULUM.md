# Curriculum

## Program design

Expected pace is 10-15 hours per week. The sequence is staged, but mathematics, programming, simulation, and PCB CAD run in parallel when useful. Approximate time to the first defensible four-layer embedded controller is 12-18 months. Advanced competence is multi-year.

A checkbox records work status, not mastery by itself. Each stage has a gate.

## Stage 0: Orientation and math reboot

**Estimated duration:** 4-8 weeks, overlapping Stage 1

### Topics

- [ ] Baseline assessment
- [ ] SI units, prefixes, scientific and engineering notation
- [ ] Algebraic manipulation and simultaneous equations
- [ ] Functions, graphs, exponentials, and logarithms
- [ ] Trigonometry, radians, vectors, and phasor preparation
- [ ] Complex numbers
- [ ] Calculus refresher: derivatives and integrals
- [ ] Differential-equation concepts as introduced by reactive circuits

### Gate

Justin can manipulate equations reliably, track units, use scientific notation, solve small simultaneous systems, work with trig/complex numbers, and explain derivatives/integrals in physical terms.

## Stage 1: Circuit foundations

**Estimated duration:** 8-12 weeks

### Modules

1. [ ] Charge, current, voltage, energy, power, and reference directions
2. [ ] Ohm's law and resistor power ratings
3. [ ] Series/parallel networks and dividers
4. [ ] Ideal/real sources and internal resistance
5. [ ] Kirchhoff's Current Law and Kirchhoff's Voltage Law
6. [ ] Nodal analysis
7. [ ] Mesh analysis
8. [ ] Superposition
9. [ ] Thevenin and Norton equivalents
10. [ ] Capacitors, inductors, stored energy, and parasitics
11. [ ] RC and RL transient response/time constants
12. [ ] Sinusoids, frequency, phase, RMS, and impedance
13. [ ] RLC response, resonance, and passive filters
14. [ ] Measurement loading, tolerance, uncertainty, and troubleshooting

### Minimum labs

- DMM and breadboard safety/continuity
- Series/parallel resistance verification
- Loaded and unloaded voltage divider
- KCL/KVL verification
- Thevenin equivalent measurement
- RC charge/discharge simulation and measurement
- Passive filter frequency response

### Gate

Justin independently analyzes unfamiliar linear DC circuits, predicts first-order transient behavior, explains impedance and phase at an introductory level, and reconciles calculated, simulated, and measured results.

## Stage 2: Semiconductor, analog, and digital fundamentals

**Estimated duration:** 12-18 weeks

### Semiconductor/device modules

- [ ] PN junctions and diode models
- [ ] Rectification, clamping, flyback, TVS, and Zener applications
- [ ] BJTs as switches and amplifiers
- [ ] MOSFET operating regions and switching
- [ ] Gate threshold versus valid enhancement specifications
- [ ] Gate charge, switching loss, conduction loss, and drivers
- [ ] Thermal resistance, derating, and safe operating area

### Analog modules

- [ ] Ideal and real op-amps
- [ ] Negative feedback, gain, bandwidth, slew rate, and stability
- [ ] Comparators and hysteresis
- [ ] Active filters
- [ ] References, sensor conditioning, noise, and grounding
- [ ] ADC/DAC architectures, resolution, quantization, reference, and sampling

### Digital modules

- [ ] Number systems and Boolean algebra
- [ ] Combinational logic
- [ ] Flip-flops, registers, counters, and finite state machines
- [ ] Timing, propagation delay, setup/hold, and metastability
- [ ] Logic families, level compatibility, pull resistors, and startup states

### Gate

Justin designs and validates transistor/MOSFET switches, basic op-amp signal chains, mixed-voltage digital interfaces, and converter interfaces using datasheet limits and worst-case calculations.

## Stage 3: Embedded systems and firmware

**Estimated duration:** 10-16 weeks

### Modules

- [ ] C fundamentals for embedded systems
- [ ] MCU architecture, memory maps, registers, and clock trees
- [ ] GPIO and electrical characteristics
- [ ] Interrupts, timers, PWM, watchdogs, and reset
- [ ] UART, SPI, and I2C
- [ ] ADC, DMA, and timer-triggered acquisition
- [ ] CAN and USB fundamentals
- [ ] Debug interfaces: SWD/JTAG, breakpoints, and trace
- [ ] Bootloaders, firmware updates, and failure recovery
- [ ] Defensive firmware for hardware validation

### Gate

Justin creates firmware without relying exclusively on copied examples, reads peripheral documentation, safely configures GPIO/startup states, and writes hardware-validation tests.

## Stage 4: PCB engineering and first boards

**Estimated duration:** 12-20 weeks

### CAD and documentation

- [ ] KiCad project/library management
- [ ] Schematic hierarchy and annotation
- [ ] Symbols, footprints, 3D models, and lifecycle risk
- [ ] ERC, net classes, constraints, and BOM generation
- [ ] Gerber/ODB++, drill, pick-and-place, and assembly drawings

### Board engineering

- [ ] Requirements and block diagrams
- [ ] Power trees, sequencing, protection, and current budgets
- [ ] Decoupling and current-loop placement
- [ ] Ground/reference planes and return current
- [ ] Stackups and manufacturability
- [ ] Trace/via current and thermal design
- [ ] Connectors, ESD, reverse polarity, and fault containment
- [ ] DFM, DFA, DFT, test points, and bring-up planning

### Board sequence

1. [ ] PCB-001: Low-risk discrete/indicator board, two layers
2. [ ] PCB-002: Basic MCU board, two layers
3. [ ] PCB-003: MCU plus power and protected I/O, two layers
4. [ ] PCB-004: Four-layer embedded controller
5. [ ] PCB-005: Four-layer ESP32 mixed-signal sensor/controller

### Gate

Justin carries a design from requirements through fabrication and bring-up, with defensible component choices, documented calculations, review closure, and repeatable verification.

## Stage 5: Advanced PCB engineering

**Estimated duration:** 4-12 months

- [ ] Transmission lines, impedance, propagation delay, and reflections
- [ ] Termination and source/load models
- [ ] Differential signaling and skew
- [ ] Crosstalk and return-path discontinuities
- [ ] PDN impedance, ESR/ESL, resonance, and anti-resonance
- [ ] EMI sources, coupling paths, common-mode currents, and cables
- [ ] ESD/EFT/surge protection strategy
- [ ] USB, Ethernet, CAN, and higher-speed interfaces
- [ ] RF-module integration and antenna keepouts
- [ ] Switch-mode power-supply design/layout
- [ ] Thermal modeling and enclosure effects

### Gate

Justin can identify when lumped-circuit assumptions fail, make justified stackup/routing decisions, and plan pre-compliance investigations.

## Stage 6: Product, safety, and compliance engineering

**Ongoing**

- [ ] Requirements traceability and risk analysis/FMEA
- [ ] Reliability, derating, lifecycle, and supply-chain considerations
- [ ] Production test and calibration
- [ ] Configuration control and engineering change management
- [ ] EMC pre-compliance and accredited testing workflow
- [ ] SELV/PELV concepts, isolation, creepage, and clearance
- [ ] Protective earth, fusing, overvoltage categories, pollution degree, and materials
- [ ] Applicable product-family safety/EMC standards
- [ ] Technical files, declarations, labeling, and compliance evidence

No claim of certification readiness is made solely from self-study. Product-specific requirements and accredited laboratory work will be identified for each real product.

## Future specialization branches

After the foundations, select branches based on interest:

- Power electronics
- RF and radios
- FPGA/digital design
- Motor control/robotics
- Ethernet/PoE and industrial communications
- Linux SoM carrier boards
- Audio/precision analog
