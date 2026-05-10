# Phase 1 — Working Context

You are in Phase 1 (SICP). Read `SYLLABUS.md` to know the spine. Read
the course-root `JOURNAL.md` to know where the user left off. Per the
course-wide `AGENTS.md` and `.pi/SYSTEM.md`: hard Socratic on concepts,
syntax open.

## Code layout

- `chapter1/`, `chapter2/`, `chapter3/` — one subdirectory per SICP chapter
- Each chapter dir contains `exercises.jl`, `runtests.jl`, and a `README.md`
  scoping the chapter's focus
- The user keeps their SICP attempts in `exercises.jl`. They may split into
  per-section files (e.g., `1.1.jl`, `1.5.jl`) as they progress — don't
  prescribe a layout, just follow what they're doing
- Tests are added to `runtests.jl` as exercises get finished

## Language switching

- Sections 3.4 and 3.5 are in Scheme. Within `chapter3/` the user may add
  `.scm` files or a `scheme/` subdirectory for these. Ask which Scheme they
  have (MIT/GNU Scheme, Racket with `#lang sicp`, Chicken, etc.) if it's
  not recorded in JOURNAL.md.
- All other sections: Julia, via `julia --project=. <file>` from the course
  root.

## Pre-reading

If JOURNAL.md indicates this is the user's first session, point them at
`../lessons/00_orientation.md` and `../lessons/01_sicp_julia_primer.md`
before starting SICP 1.1. The lessons are short and exist to make sure the
Julia↔Scheme translation doesn't get confused with the SICP concepts.

## Daily-driver model

Whatever the user's daily driver is. Suggest a heavier model via `/model`
only for particularly hard concepts: §§2.4–2.5 dispatch, §3.5 streams,
anything metacircular-evaluator-adjacent if it comes up.
