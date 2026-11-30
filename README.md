# Electrical Engineering Self-Study

A structured, practical self-study program for Justin to develop engineering-level competence in circuit analysis, embedded systems, and multilayer PCB design.

## Authoritative project state

This repository is the durable source of truth. Copilot conversations are disposable working sessions.

A fresh AI session should begin with [CONTRIBUTING_AI.md](CONTRIBUTING_AI.md), then read [MASTER_CONTEXT.md](MASTER_CONTEXT.md), [PROGRESS.md](PROGRESS.md), and only the relevant portion of [CURRICULUM.md](CURRICULUM.md).

## Daily workflow

1. Start a Copilot conversation with the repository URL.
2. Ask Copilot to follow `CONTRIBUTING_AI.md` and resume from `PROGRESS.md`.
3. Complete the assigned theory, problems, simulation, or lab.
4. Record calculations, predictions, measurements, and conclusions in the applicable lesson or lab folder.
5. Have Copilot review the work before marking a competency complete.
6. Update `PROGRESS.md` and `Context_Restores/EE_CONTEXT_RESTORE.md` after meaningful milestones.
7. Commit and push the changes.

Suggested resume prompt:

```text
Resume my electrical engineering curriculum from:
https://github.com/Rooster7734/ee-self-study

Read CONTRIBUTING_AI.md, MASTER_CONTEXT.md, PROGRESS.md, and the relevant section of CURRICULUM.md. Tell me exactly what I should work on next. Do not assume completion of anything not recorded in PROGRESS.md.
```

## Core method

Every practical topic should use this evidence chain where applicable:

`calculate -> predict -> simulate -> build -> measure -> explain -> document`

Observations should be labeled as:

- **KNOWN**: established by an authoritative source or stated requirement
- **CALCULATED**: derived mathematically
- **SIMULATED**: produced by a named model/tool
- **MEASURED**: observed with identified equipment and conditions
- **ASSUMED**: provisional and awaiting verification

## Repository map

- `MASTER_CONTEXT.md`: stable student background, goals, constraints, and teaching approach
- `CURRICULUM.md`: long-term roadmap and stage gates
- `PROGRESS.md`: current state and next action
- `RESOURCES.md`: curated external learning resources
- `EQUIPMENT.md`: purchase roadmap
- `Lessons/`: lesson notes and exercises
- `Labs/`: physical and simulated laboratory records
- `Assessments/`: competency checks
- `Projects/`: design projects and supporting evidence
- `Design_Reviews/`: formal review records
- `Context_Restores/`: emergency AI bootstrap
- `Scripts/`: optional repository maintenance helpers

## Safety

Initial work is limited to low-voltage, current-limited DC circuits. Mains-powered design is deferred until the curriculum explicitly reaches isolation, creepage/clearance, overcurrent protection, earthing, enclosure/fire considerations, applicable safety standards, and supervised validation.
