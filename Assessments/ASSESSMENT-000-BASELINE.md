# ASSESSMENT-000: Baseline Electronics and Mathematics

- Date assigned: 2026-12-01
- Date completed:
- Related stages: Stage 0 and Stage 1
- Conditions: CLOSED RESOURCE unless a question explicitly says otherwise
- Calculator: Allowed for arithmetic; do not use equation-solving or AI assistance
- Status: NOT STARTED

## Purpose

This is a diagnostic assessment. It does not determine whether Justin is capable of completing the program. It determines where instruction should begin, which math topics can be accelerated, and which electronics concepts require first-principles treatment.

Preserve every original answer, including guesses and `I do not know`. Do not research unfamiliar terms. Explain reasoning where requested.

## Submission instructions

Enter answers directly under each `Answer:` heading. For calculations, show the equation, substitutions, units, and result. If uncertain, state the uncertainty rather than searching for the answer.

## Section A: Units, notation, and algebra

### A1. Engineering notation

Convert each value to engineering notation using an appropriate SI prefix.

1. `0.0000047 F`
2. `2,200,000 ohms`
3. `0.015 A`
4. `0.000000001 F`

**Answer:**

### A2. Prefix conversion

Convert:

1. `3.3 kΩ` to ohms
2. `470 µA` to amperes
3. `0.1 µF` to nanofarads
4. `12 mV` to volts

**Answer:**

### A3. Rearranging equations

Rearrange each equation for the requested variable.

1. `V = I R`, solve for `R`
2. `P = V I`, solve for `I`
3. `Vout = Vin × R2 / (R1 + R2)`, solve for `R2`

For item 3, show the algebraic steps even if the final expression is uncertain.

**Answer:**

### A4. Simultaneous equations

Solve for `x` and `y`:

```text
2x + y = 11
x - y = 1
```

**Answer:**

### A5. Trigonometry

A right triangle has an adjacent side of 4 and an opposite side of 3 relative to angle `θ`.

1. Calculate `θ` in degrees.
2. State which trigonometric ratio was used.

**Answer:**

## Section B: Electrical quantities and basic relationships

### B1. Concepts

In your own words, define:

1. Voltage
2. Current
3. Resistance
4. Electrical power
5. Electrical energy

Do not worry about textbook wording. The goal is to capture your current mental model.

**Answer:**

### B2. Ohm's law and power

A `1 kΩ` resistor is connected across an ideal `5 V` source.

1. Calculate current through the resistor.
2. Calculate power dissipated by the resistor.
3. Would a `1/8 W` resistor be adequate under ideal steady-state conditions? Explain using the calculated value and a practical margin consideration.

**Answer:**

### B3. Unknown voltage

A load consumes `6 W` while drawing `0.5 A`.

1. Calculate the voltage across the load.
2. Name the equation used.

**Answer:**

### B4. Energy

A device consumes `10 W` continuously for `3 hours`.

1. Calculate energy in watt-hours.
2. Convert the result to joules using `1 Wh = 3600 J`.

**Answer:**

## Section C: Resistor networks

### C1. Series circuit

A `12 V` source powers three series resistors: `1 kΩ`, `2 kΩ`, and `3 kΩ`.

Calculate:

1. Total resistance
2. Circuit current
3. Voltage across each resistor
4. Power dissipated by the `3 kΩ` resistor

**Answer:**

### C2. Parallel circuit

Two resistors, `1 kΩ` and `2 kΩ`, are connected in parallel across `6 V`.

Calculate:

1. Equivalent resistance
2. Current through each branch
3. Total source current
4. Total power delivered by the source

**Answer:**

### C3. Voltage divider

A divider uses `R1 = 10 kΩ` from `12 V` to `Vout` and `R2 = 5 kΩ` from `Vout` to ground.

1. Predict unloaded `Vout`.
2. A `5 kΩ` load is then connected from `Vout` to ground. Without researching, explain whether `Vout` rises, falls, or stays the same and why.
3. If able, calculate the loaded `Vout`.

**Answer:**

## Section D: Circuit reasoning

### D1. Kirchhoff's laws

Without researching, state anything you currently know about:

1. Kirchhoff's Current Law
2. Kirchhoff's Voltage Law

`I do not know` is a valid diagnostic answer.

**Answer:**

### D2. Node-current problem

At one node, `5 mA` enters. Two known branches carry `1.2 mA` and `2.3 mA` away from the node. Assume no charge accumulates at the node.

Calculate the current and direction in a fourth branch.

**Answer:**

### D3. Loop-voltage problem

A circuit loop contains a `9 V` source and two resistor voltage drops. One drop is `2.5 V`.

Assuming ideal wires and no other elements, calculate the other voltage drop and explain the reasoning.

**Answer:**

### D4. Open and short circuits

Describe what an ideal open circuit and an ideal short circuit imply for:

- Resistance
- Current path
- Voltage behavior
- Practical hazards or consequences

**Answer:**

## Section E: Components and schematics

### E1. Component understanding

Briefly state what you currently understand about each component. Do not research.

1. Capacitor
2. Inductor
3. Diode
4. BJT
5. MOSFET
6. Op-amp
7. Voltage regulator
8. ADC
9. DAC

**Answer:**

### E2. Diode reasoning

An LED is connected directly across a `5 V` source with no resistor or driver circuit.

1. Is this a valid design?
2. What failure mechanism or uncontrolled quantity concerns you?
3. What additional component would normally be included?

**Answer:**

### E3. MOSFET reasoning

A microcontroller GPIO output is `3.3 V`. Someone selects an N-channel MOSFET because its datasheet lists `VGS(th) = 2 V`.

Without researching, explain whether the threshold specification alone proves the MOSFET will work well as a load switch at `3.3 V` gate drive.

**Answer:**

### E4. Schematic interpretation

Describe the difference between:

1. A wire crossing with a junction dot
2. A wire crossing without a junction dot
3. A net label
4. Ground as a circuit reference versus protective earth

If any item is unfamiliar, say so.

**Answer:**

## Section F: Measurement and laboratory safety

### F1. Measuring voltage

Explain how a multimeter is connected to measure voltage across a resistor in a powered circuit. Include meter mode, lead placement, and whether the circuit must be opened.

**Answer:**

### F2. Measuring current

Explain how a multimeter is connected to measure current through a resistor. Include meter mode, lead-jack considerations, and what happens if a meter configured for current is placed directly across a voltage source.

**Answer:**

### F3. Measuring resistance

Can resistance normally be measured accurately while the circuit is powered? Explain.

**Answer:**

### F4. Current-limited first power-up

You are powering a newly assembled `5 V` PCB expected to draw approximately `100 mA`.

Describe a cautious first-power-up procedure using an adjustable bench supply. Include:

- Initial voltage setting
- Initial current-limit strategy
- Output-enable state while wiring
- What readings or signs you would watch
- What would cause you to stop

**Answer:**

### F5. Breadboard risk review

List at least five mistakes or failure modes that could occur when building a low-voltage circuit on a solderless breadboard.

**Answer:**

## Section G: Troubleshooting approach

A `3.3 V` microcontroller board does not power up when connected to a bench supply. The supply is set to `5 V`, and its display shows `0.00 V` and constant-current mode at the current limit.

Without assuming one cause, provide an ordered troubleshooting plan. Distinguish observations from hypotheses.

**Answer:**

## Section H: Learning baseline

### H1. Confidence ratings

Rate current confidence from 0 to 5:

| Area | Rating |
|---|---:|
| Algebra | |
| Trigonometry | |
| Scientific/engineering notation | |
| Unit conversion | |
| Ohm's law and power | |
| Series/parallel circuits | |
| Reading schematics | |
| Using a multimeter | |
| Breadboarding | |
| Component datasheets | |
| Embedded programming | |

### H2. Equipment detail

Record the exact make/model of the available multimeter, soldering/hot-air station, ESP boards, Raspberry Pi boards, and any other relevant electronics tools that are readily identifiable.

**Answer:**

### H3. Study scheduling

For the first four weeks, identify the most realistic recurring study windows totaling approximately 10-15 hours per week.

**Answer:**

## Reviewer section

Do not complete this section before submission.

### Competency evidence

| Area | Evidence observed | Initial placement | Remediation or acceleration |
|---|---|---|---|

### Misconceptions requiring correction

### Recommended Week 1 starting point

### Equipment or software required for Week 1

### Final diagnostic decision
