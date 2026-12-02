# Week 1: Electrical Quantities, Units, Ohm's Law, and Measurement Safety

## Week objective

Build a stable quantitative model of voltage, current, resistance, power, and energy; restore essential unit/algebra fluency; and establish safe multimeter habits before powered physical labs.

## Expected time

10-14 hours across five core sessions. Optional extension work may be added, but do not compress the core practice into one long sitting.

## Required resources and equipment

- `ASSESSMENT-000-BASELINE-REVIEW.md`
- Calculator
- Klein ET270 multimeter and its manual
- Breadboard, jumpers, and assorted resistors
- CRUMB simulator, if convenient
- Safe low-voltage DC source for later sessions only

A bench supply is useful but not required this week. Do not use the variac.

## Session 1 — Units and the electrical model (2 hours)

### Learn

- SI prefix ladder: p, n, µ, m, base, k, M
- Engineering notation in powers divisible by three
- Charge (`Q`, coulombs), current (`I`, amperes), voltage (`V`, volts), resistance (`R`, ohms)
- Power (`P`, watts) and energy (`E`, joules or Wh)

### Required exercise

Create a one-page handwritten or digital reference containing:

- every prefix above with power of ten;
- `1 A = 1 C/s`;
- `P = VI`;
- `E = Pt`;
- one example conversion in each direction for µ, m, k, and M.

Then solve 20 prefix conversions. Target: at least 18 correct without a conversion website.

## Session 2 — Ohm's law with units (2-3 hours)

### Learn

- `V = IR`
- `I = V/R`
- `R = V/I`
- Unit cancellation and reasonableness checks

### Required problems

Solve at least 15 mixed problems. For every problem write:

1. known quantities with units;
2. target quantity;
3. selected equation;
4. substituted values in base or consistently scaled units;
5. answer with unit;
6. reasonableness check.

Mandatory examples:

- 5 V across 1 kΩ → calculate current
- 12 V with 20 mA → calculate resistance
- 2.2 kΩ carrying 3 mA → calculate voltage

## Session 3 — Power and energy (2 hours)

### Learn

- `P = VI`
- Derived resistor forms: `P = I²R` and `P = V²/R`
- `E = Pt`
- Component ratings versus calculated operating values

### Required problems

Rework assessment B2 and B4 correctly, preserving the original assessment answers in the workbook. Then complete ten new problems that mix Ω/kΩ, A/mA, W/mW, and Wh/J.

## Session 4 — Multimeter safety and passive checks (2-3 hours)

### Learn before touching a powered circuit

- COM and V/Ω jack usage
- Current-input jacks and fuse limitations
- Voltage measured in parallel
- Current measured in series
- Resistance/continuity measured with power removed
- Why a current-configured meter across a source behaves like a short

### Physical lab: unpowered only

1. Inspect the Klein ET270 manual for input-jack and fuse ratings.
2. With no power connected, measure and record ten resistor values.
3. Compare measured values with nominal values and tolerance bands.
4. Verify breadboard rail continuity and identify any split rails.
5. Build an unpowered series chain and confirm end-to-end resistance.

Do not perform current measurements yet.

## Session 5 — First calculation/simulation/measurement chain (2-4 hours)

Proceed only after Session 4 is reviewed or the meter-safety checks are answered correctly.

### Circuit

Use a safe 5 V source and a resistor selected to keep current below 10 mA.

### Evidence chain

1. **CALCULATED:** choose resistor and predict current and power.
2. **SIMULATED:** reproduce in CRUMB, if available.
3. **MEASURED:** verify source voltage and resistor voltage using the meter in voltage mode.
4. **ANALYZED:** explain discrepancies and instrument effects.

Current measurement is deferred until the series-meter procedure is explicitly reviewed.

## Week 1 completion criteria

- 90% or better on a 20-item SI-prefix check
- 80% or better on mixed Ohm's-law problems with correct units
- Correct distinction among power and energy
- Correct explanation of multimeter voltage/current/resistance connections
- Safe completion of unpowered resistor and breadboard checks
- One documented calculate/simulate/measure exercise

## Stop conditions

Stop physical work if:

- meter lead placement or input jack is uncertain;
- circuit polarity is uncertain;
- the source voltage is above the assigned value;
- an unexpected hot component, odor, smoke, or source-current indication occurs;
- mains voltage or the variac becomes involved.
