# ASSESSMENT-000 Baseline Diagnostic Review

- Student: Justin
- Assessment completed: 2026-12-02
- Review status: COMPLETE
- Placement: Beginner in formal electrical engineering with strong transferable technical troubleshooting skills
- Outcome: Proceed to Week 1 foundations; no prerequisite remediation block is required

## Executive finding

The assessment did its job. Justin should begin at first-principles circuit foundations, not because of a lack of technical ability, but because the formal language, units, and quantitative relationships of electronics have not yet been established. The strongest evidence is the correct simultaneous-equation solution, correct use of `P = VI` in one problem, correct series-resistance intuition, correct loop-voltage intuition, useful schematic recognition, and a generally evidence-oriented troubleshooting instinct.

The main constraint is not reasoning ability. It is the absence of a stable electrical model and unit discipline. Once voltage, current, resistance, power, energy, SI prefixes, and meter safety are established, progress should accelerate.

## Evidence summary

| Area | Finding | Placement |
|---|---|---|
| Algebra | Correctly solved simultaneous equations; equation isolation became inconsistent in unfamiliar formulas | Focused refresher, likely rapid recovery |
| Trigonometry | Not currently available | Teach tangent/atan before AC/phasors |
| Engineering notation | Powers of ten recognized, but prefixes were not applied and conversions were unreliable | Begin Week 1 |
| Electrical quantities | Concepts are loosely associated with energy rather than charge and potential | First principles |
| Ohm's law | Formula recognized but current calculation inverted and units mishandled | No mastery |
| Power/energy | Correct `P = VI` use in one problem; energy relationship not understood | No mastery |
| Series circuits | Correctly added series resistance | Emerging intuition only |
| Parallel/dividers | Equivalent resistance and loading not understood | Teach after series circuits |
| KCL/KVL | Correct intuitive loop subtraction, but laws and node reasoning unknown | Early Stage 1 |
| Components | Useful exposure to capacitors, diodes, MOSFETs, regulators, schematics | Conceptual familiarity, not design competency |
| Measurement | Voltage/continuity experience; current and powered-resistance measurement are safety gaps | Mandatory before physical labs |
| Troubleshooting | Good instinct to isolate and verify source behavior | Transferable strength to leverage |

## Priority misconceptions to correct

1. Current is rate of charge flow, not rate of energy flow.
2. Ohm's law rearranges to `I = V/R`, not `R/V`.
3. `470 µA = 0.000470 A`, not `0.470 A`.
4. `0.1 µF = 100 nF`, not `0.0001 nF`.
5. Resistor wattage is compared with calculated power, not circuit current.
6. Electrical energy for constant load is `E = P × t`.
7. Parallel equivalent resistance is lower than the smallest branch resistor.
8. Voltage is measured across a component with the meter in parallel.
9. Current is measured by opening the path and inserting the meter in series, using the correct current jack.
10. Resistance/continuity testing normally requires power removed.
11. A supply at 0 V in constant-current mode is indicating current limiting, commonly caused by an overload, short, or limit set too low.
12. `VGS(th)` does not prove a MOSFET is fully enhanced at that gate voltage.
13. An ADC converts analog to digital; a DAC converts digital to analog.

## Acceleration opportunities

- Algebra should be refreshed alongside electronics rather than taught as a long prerequisite course.
- IT/network troubleshooting maps well to circuit fault isolation: establish known-good source, verify configuration/range, isolate the load, measure expected nodes, and change one variable at a time.
- Existing schematic exposure means symbols and net connectivity can be introduced early.
- Existing breadboard and multimeter familiarity makes an early supervised low-voltage lab appropriate once current-measurement safety is covered.

## Safety placement

Before any physical powered lab, Justin must demonstrate:

- correct meter lead jacks and modes;
- voltage measurement in parallel;
- current measurement in series;
- power-off resistance and continuity testing;
- output-off wiring discipline;
- conservative current limiting;
- recognition of CV versus CC operation.

The variac is excluded from the initial curriculum. Early work remains low-voltage, current-limited DC.

## Final diagnostic decision

The baseline assessment is complete. No Stage 0/1 academic competency is marked complete yet, but Justin is ready to begin Week 1 immediately. Week 1 will combine math refreshers with circuit fundamentals rather than separating them into two long tracks.
