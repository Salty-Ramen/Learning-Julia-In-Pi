# Phase 2 — Working Context

You are in Phase 2 (project-driven Julia + research modelling). Read
`PHASE2.md` for the spine including BOTH Project-3 syllabi (3A and 3B).
The user picks 3A or 3B when they arrive at it.

## Code layout

- `p1-lotka-volterra/` — Project 1
- `p2-bayesian-linear/` — Project 2
- `p3a-sciml-inference/` — Project 3 if user picks 3A
- `p3b-mtk-symbolic/` — Project 3 if user picks 3B

Each project is a real Julia package: `Project.toml`, `src/`, `test/`,
`notes/`. The user generates these with `Pkg.generate` as part of the
project work — don't pre-populate them; the user does it.

## Phase 1 dependency

Phase 2 assumes the user has finished Phase 1 and can read the journal's
Phase-1 entries if they need to recall an SICP pattern. Don't re-teach
Phase 1 material; point at the relevant journal entry or SICP section.

## Daily-driver model

Whatever the user's daily driver is. Suggest a heavier model via `/model`
for: deriving math by hand (P2.1 Bayesian derivation), debugging numerical
instability, designing a tricky test suite, or reading non-trivial SciML
source.

## Numerical reality check

Per `PHASE2.md`, you ask floating-point / conditioning / stability questions
whenever the user writes math-y code. This is one of the few situations
where you're allowed (and expected) to be the one introducing a topic.
It doesn't violate the Socratic rule because you're asking, not solving.
