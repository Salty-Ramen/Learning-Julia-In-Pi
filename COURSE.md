# Course: SICP with Julia

> This file is the high-level course map. The authoritative per-chapter spine
> lives in `phase1/SYLLABUS.md` (page ranges, curated exercise numbers,
> verify-boxes, exit criteria) and `phase2/PHASE2.md` (project time budgets,
> numerical-reality-check thread, both Project-3 syllabi). Read both when
> starting each phase.

## Course promise

By the end of this course you should be able to:

- Read SICP actively and translate its core ideas into Julia.
- Reason with substitution, abstraction barriers, data-directed design, mutation, streams, and concurrency concepts.
- Build small interpretable programs from simple procedures and data abstractions.
- Transition from fundamentals into scientific/research modelling in Julia.

## How to study each section

For every SICP section:

1. Read the section once quickly for shape.
2. Read again with Julia open.
3. Type small examples yourself; do not copy mechanically.
4. Attempt exercises before asking for help.
5. When stuck, ask for a hint or a question, not a solution.
6. Record insights in `notes/` and update `progress_journal.md`.

## Phase 1: SICP fundamentals

### Chapter 1 — Building Abstractions with Procedures

Location: `phase1/chapter1/`. Spine: `phase1/SYLLABUS.md` § "Chapter 1".

Core goals:
- Expressions, names, and evaluation.
- Applicative vs normal order.
- Substitution model.
- Procedures as abstractions.
- Recursion vs iteration.
- Higher-order procedures.
- Fixed points and numerical methods.

Milestones:
- Explain the substitution model on paper.
- Implement iterative and recursive processes in Julia.
- Use functions as arguments and return values.
- Complete selected exercises from 1.1 through 1.46.

### Chapter 2 — Building Abstractions with Data

Location: `phase1/chapter2/`. Spine: `phase1/SYLLABUS.md` § "Chapter 2".

Core goals:
- Data abstraction and representation independence.
- Pairs/lists analogues in Julia.
- Hierarchical data and trees.
- Symbolic data.
- Generic operations and data-directed programming.

Milestones:
- Maintain abstraction barriers in code.
- Represent rational numbers, intervals, trees, and symbolic expressions.
- Compare SICP pairs/lists with Julia tuples, arrays, structs, and multiple dispatch.

### Chapter 3 — Modularity, Objects, and State

Location: `phase1/chapter3/`. Spine: `phase1/SYLLABUS.md` § "Chapter 3".

Required sections:
- 3.1 Assignment and Local State — in Julia.
- 3.4 Concurrency — concept-first, likely Scheme plus Julia comparison.
- 3.5 Streams — concept-first, Scheme and Julia iterator/lazy comparisons.

Milestones:
- Explain why assignment changes the evaluation model.
- Build stateful closures in Julia.
- Understand hazards of shared state and interleavings.
- Explain streams as delayed/lazy computation.

## Phase 2: Julia for research modelling

Location: `phase2/`. Spine: `phase2/PHASE2.md` (time budgets per sub-task,
both 3A and 3B syllabi).

### Project 1: Lotka-Volterra

- Implement Euler or RK4 by hand.
- Compare with `DifferentialEquations.jl`.
- Learn Julia arrays, functions, structs, plotting, and SciML problem definitions.

### Project 2: Bayesian linear model

- Generate synthetic data.
- Write likelihoods and priors by hand.
- Sample or approximate posterior manually.
- Rebuild in `Turing.jl`.

### Project 3: Capstone

Choose one:

A. Parameter inference and sensitivity:
- Reuse Lotka-Volterra.
- Estimate parameters from synthetic data with `Optimization.jl`.
- Inspect gradients/sensitivities with `SciMLSensitivity.jl`.

B. Symbolic-numeric workflow:
- Build a model in `ModelingToolkit.jl`.
- Generate and solve optimized numerical code.
- Perform parameter estimation.

## Recommended weekly rhythm

- 4 study sessions per week, 60-90 minutes each.
- 1 review session per week for journal cleanup and spaced repetition.
- Exercises matter more than page count.

## Assessment checkpoints

At the end of each chapter or project, write a short note answering:

1. What abstractions did I build?
2. What evaluation model was I using?
3. What hidden assumptions did my representation make?
4. Which errors recurred?
5. What would I explain differently to a beginner?
