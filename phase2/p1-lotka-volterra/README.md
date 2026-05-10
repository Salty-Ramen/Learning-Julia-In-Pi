# Project 1 — Lotka-Volterra Predator-Prey

Spine: `../PHASE2.md` § "Project 1". ~3 weeks at 5–10 hrs/week.

## Subtasks

- **P1.1** By-hand Euler simulation (~1 week)
- **P1.2** By-hand RK4 (~3–4 days)
- **P1.3** Port to `DifferentialEquations.jl` (~1 week)
- **P1.4** Polish into a proper Julia package (~3–4 days)

## Deliverable

A real Julia package living in this directory:

```
p1-lotka-volterra/
├── Project.toml          ← you create with Pkg.generate
├── Manifest.toml
├── src/LotkaVolterra.jl
├── test/runtests.jl
└── notes/
```

Generate it yourself when you start P1.4 — do not pre-populate. The tutor
won't scaffold this for you; `Pkg.generate` is a syntax-help question
you can ask freely.

## Numerical reality check

Every Phase-2 project has a floating-point / stability thread. For LV:
energy is not conserved by Euler, but the phase trajectory should still
be a closed loop. When it drifts, that's not a bug — that's what Euler is.
The tutor will ask why.

## Exit criteria

See `../PHASE2.md` § "P1 exit criteria". All `Verify` items checked, tests
green from a fresh clone, you can explain RK4 to a confused friend in
5 minutes.
