# Learning Julia — SICP + SciML

A self-directed course: programming fundamentals through **SICP (selectively,
in Julia + a bit of Scheme)** → research modelling with **Julia's SciML stack**.

The course is driven by a pi tutor with **Hard Socratic discipline** — it
will not write SICP exercise solutions for you, period. Syntax help is open.
See `.pi/SYSTEM.md` for the full rules.

## How this is structured on disk

All pi config is **project-local** under `.pi/` — nothing is installed
globally, so running pi outside this directory keeps your normal
coding-agent behaviour untouched.

```
Learning-Julia-final/
├── README.md                  ← you are here
├── AGENTS.md                  ← course-wide context, auto-loaded by pi
├── COURSE.md                  ← high-level course map
├── JOURNAL.md                 ← running journal (tutor reads/writes)
├── Project.toml, Manifest.toml ← Julia env (lightweight; Phase 2 adds deps)
├── src/SICPWithJulia.jl       ← tiny shared helper module
├── test/runtests.jl           ← Julia test runner
│
├── lessons/                   ← orientation + Julia-for-SICP primer
├── phase1/                    ← SICP
│   ├── SYLLABUS.md            ← Phase 1 spine with exit criteria
│   ├── JOURNAL_TEMPLATE.md    ← schema reference
│   ├── AGENTS.md              ← phase-specific context
│   ├── chapter1/              ← §1.1–§1.3 (exercises.jl, runtests.jl, README)
│   ├── chapter2/              ← §2.1–§2.5
│   └── chapter3/              ← §3.1 Julia; §3.4 & §3.5 Scheme
├── phase2/                    ← project-driven research modelling
│   ├── PHASE2.md              ← Phase 2 spine (includes BOTH Proj-3 syllabi)
│   ├── JOURNAL_TEMPLATE.md
│   ├── AGENTS.md
│   ├── p1-lotka-volterra/
│   ├── p2-bayesian-linear/
│   ├── p3a-sciml-inference/
│   └── p3b-mtk-symbolic/
├── notes/                     ← your own reflections
├── resources/references.md    ← external reading links
│
└── .pi/                       ← project-local pi config (NOT global)
    ├── SYSTEM.md              ← Hard Socratic system prompt (replaces default)
    ├── settings.json          ← project pi settings
    ├── skills/                ← tutor, exercise-checker, concept-quiz,
    │                            julia-style-review, journal
    └── prompts/               ← /concede, /heavy, /quiz, /wrap
```

## Quick start

### 1. Prerequisites

- Julia 1.10+ (for Phase 1 and 2)
- pi (you already have this, since you're reading this file)
- For Phase 1 §§3.4 and 3.5: MIT/GNU Scheme, Racket with `#lang sicp`, or
  Chicken Scheme (install when you get there, not now)

### 2. Instantiate the Julia project

From this directory:

```bash
julia --project=. -e 'using Pkg; Pkg.instantiate()'
```

### 3. Launch pi from this directory

```bash
cd ~/Documents/Learning-Julia-final
pi
```

You should see in the startup header:

- **Loaded AGENTS.md** entries for `AGENTS.md` (and `phase1/AGENTS.md` or
  `phase2/AGENTS.md` if you're in a phase subdir)
- **System prompt** replaced from `.pi/SYSTEM.md`
- **Skills**: `tutor`, `exercise-checker`, `concept-quiz`,
  `julia-style-review`, `journal`
- **Prompts**: `/concede`, `/heavy`, `/quiz`, `/wrap`

If any are missing, run `/settings` to inspect, and `/reload` after fixing.

### 4. First session

Tell the tutor:

> "This is session 1. Start Phase 1, Chapter 1, Section 1.1."

The tutor will:

1. Read `JOURNAL.md` to orient.
2. Point you at `lessons/00_orientation.md` and `lessons/01_sicp_julia_primer.md`.
3. Run the setup check in `phase1/chapter1/exercises.jl`.
4. Begin SICP 1.1.

## Slash commands you have

| Command | Use when |
|---|---|
| `/concede` | You've burned enough time on an exercise; show me the solution + 3 comprehension questions. Deliberately expensive to use. |
| `/wrap` | End of session — append to JOURNAL.md. |
| `/quiz` | Spaced-repetition quiz on `[shaky]` / `[surfaced]` concepts. |
| `/heavy` | Suggest switching to a heavier reasoning model for a hard concept. |

Plus `/skill:tutor`, `/skill:exercise-checker`, etc. for forcing a specific
skill load.

## Rules of engagement (reminder)

From `.pi/SYSTEM.md`:

1. **The tutor will not write SICP solution code for you.** Ever. It will
   run your code, name the error, and ask a pointed question.
2. **Syntax is fair game.** "What's Julia's `cons`?" → direct answer.
   "Solve exercise 1.11 for me" → declined.
3. **Pushback is expected.** If you push for a solution, the tutor declines
   up to three times before reminding you `/concede` exists. Relenting
   trains the discipline away.
4. **Every session ends with `/wrap`.** The tutor appends to `JOURNAL.md`;
   you edit it — your edits are authoritative.

## Phase 2 dependencies

Don't install upfront. Each project's directory will add deps as you arrive
at it, so the resolver stays fast and you learn the ecosystem piecewise.
See `phase2/PHASE2.md` and each project's `README.md` when you get there.

## Why nothing is in `~/.pi/`

pi's docs specify that `./.pi/SYSTEM.md`, `./.pi/skills/`, `./.pi/prompts/`,
and `./.pi/settings.json` are **project-local** and only loaded when pi is
launched from inside this directory (or a subdirectory up to the nearest
git/filesystem boundary).

The `.pi/SYSTEM.md` here fully replaces pi's default coding-agent system
prompt while in this directory. That's what we want — the tutor is not a
coding agent, it's a disciplined SICP tutor.

Running pi in any other directory uses your normal global config, untouched.
