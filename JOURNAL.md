# Journal — SICP + Julia Course

This file is the persistent memory of the course. Both you and the agent
write to it. The agent reads it at session start and appends at session end.

One journal for the whole course (Phase 1 and Phase 2). Tag each entry's
**Section** field with the phase+section so it's greppable later
(e.g. `phase1/1.2.1`, `phase2/p1.3`).

## Schema

Each entry:

```
## YYYY-MM-DD <short title>

- **Section**: <e.g. phase1/1.2.1, phase2/p1.3>
- **Status**: <in-progress | completed | conceded | blocked>
- **What happened**: <2-3 sentences>
- **Tags**: <[shaky] [surfaced] [completed] [stuck] [conceded]>
- **Next**: <what you said you'd do next>
```

## Tag semantics

- `[shaky]` — you flagged this concept as not-confident.
- `[surfaced]` — exercise-checker found a misconception.
- `[completed]` — exercise passed all three checker steps including style.
- `[stuck]` — significant time without progress; sleep on it.
- `[conceded]` — you used `/concede` and were shown the solution.

## Concept index (manually maintained)

Add concepts here as you encounter them. Mark with confidence: 🟢 confident,
🟡 partial, 🔴 shaky. The concept-quiz skill uses this.

| Concept | Section | First seen | Last quizzed | Confidence |
|---|---|---|---|---|

(Add rows as you go. Don't pre-populate; only add what you've actually met.)

## Curriculum checklist

### Phase 1 — SICP (selective)

- [ ] Ch 1  Building Abstractions with Procedures
  - [ ] 1.1 Elements of programming
  - [ ] 1.2 Procedures and the processes they generate
  - [ ] 1.3 Higher-order procedures
- [ ] Ch 2  Building Abstractions with Data
  - [ ] 2.1 Introduction to data abstraction
  - [ ] 2.2 Hierarchical data and the closure property
  - [ ] 2.3 Symbolic data
  - [ ] 2.4 Multiple representations for abstract data
  - [ ] 2.5 Systems with generic operations
- [ ] Ch 3  Modularity, Objects, and State  *(selected sections)*
  - [ ] 3.1 Assignment and local state            (Julia)
  - [ ] 3.4 Concurrency                           (Scheme)
  - [ ] 3.5 Streams                               (Scheme)

### Phase 2 — Julia for research modelling

- [ ] Project 1  Lotka–Volterra (hand-rolled Euler/RK4 → `DifferentialEquations.jl`)
- [ ] Project 2  Bayesian linear model (hand-rolled MCMC → `Turing.jl`)
- [ ] Project 3  SciML composition — choose 3A or 3B
  - [ ] 3A  Parameter inference & sensitivity (`Optimization.jl` + `SciMLSensitivity.jl`)
  - [ ] 3B  Symbolic-numeric workflow (`ModelingToolkit.jl`)

---

## Entries

(New entries below this line. Newest at the bottom.)

## 2026-05-10 course setup

- **Section**: phase1/pre (orientation)
- **Status**: in-progress
- **What happened**: Course scaffolded: tarball agent machinery merged with
  Learning-Julia-2 lesson/package scaffolding under a single course-local
  `.pi/` config. No global pi state was modified.
- **Tags**: —
- **Next**: Read `lessons/00_orientation.md`, then `lessons/01_sicp_julia_primer.md`,
  run the setup check in `phase1/chapter1/exercises.jl`, then begin SICP 1.1.
