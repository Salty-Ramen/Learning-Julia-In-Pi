# Phase 1 — SICP (selective)

Roughly 4–6 months at 5–10 hrs/week. Skipping Ch. 4–5.

## Language strategy

- Ch. 1: Julia. (Maps cleanly. Functions, recursion, higher-order — all fine.)
- Ch. 2: Julia. (Sec 2.4–2.5 generic operations require some thought to
  render in Julia's multiple-dispatch idiom; that's the point — it's where
  Julia is most distinctive.)
- Ch. 3.1: Julia. (Mutation, environment model — fine in Julia.)
- Ch. 3.4: Scheme. (SICP's concurrency primitives are Scheme-flavoured;
  forcing them into Julia channels distorts the lesson. Switch and switch back.)
- Ch. 3.5: Scheme. (Streams need lazy evaluation as a first-class concept;
  Julia has lazy iterators but the SICP exposition is built around `cons-stream`.
  Scheme is right here.)

For Scheme: MIT/GNU Scheme is canonical for SICP. Racket with `#lang sicp`
also works and is easier to install on most systems. User's choice.

## Chapter 1 — Building Abstractions with Procedures

Goal: substitution model, recursion vs iteration, higher-order functions.

### 1.1 Elements of Programming
- **Read**: pp. 1–30 (SICP 2nd ed)
- **Exercises**: 1.1–1.8 (warmup), with focus on 1.5 (applicative vs normal),
  1.6 (cond vs if), 1.7 (good-enough?), 1.8 (cube root)
- **Verify**: can you predict what 1.5 prints under each evaluation order
  WITHOUT running it, and explain why?

### 1.2 Procedures and the Processes They Generate
- **Read**: pp. 31–62
- **Exercises**: 1.9–1.13 (process visualisation), 1.16–1.19 (iterative
  exponentiation, GCD), 1.27–1.28 (Fermat / Miller-Rabin)
- **Verify**: produce process-tree diagrams (on paper or markdown) for two
  of 1.9/1.10. Explain space behaviour of each.
- **Concept checkpoint**: can you explain *recursive process vs recursive
  procedure* unprompted? Concept-quiz this in a later session.

### 1.3 Higher-Order Procedures
- **Read**: pp. 63–94
- **Exercises**: 1.29 (Simpson's rule), 1.30 (iterative sum), 1.31–1.33
  (product, accumulate, filtered-accumulate), 1.34 (semantics question),
  1.35–1.39 (fixed points, continued fractions), 1.40–1.46 (procedural
  abstraction patterns: average-damp, repeated, smooth, etc.)
- **Verify**: implement `accumulate` once, then use it to write `sum`,
  `product`, and one new aggregator without copying the loop structure.
- **Concept checkpoint**: what does it mean for a function to be
  "first-class"? List four things you can do with a first-class function
  that you cannot do with a non-first-class one.

## Chapter 2 — Building Abstractions with Data

Goal: data abstraction, hierarchical and symbolic data, generic operations
via dispatch (this maps directly to Julia's multiple dispatch).

### 2.1 Introduction to Data Abstraction
- **Read**: pp. 95–112
- **Exercises**: 2.1–2.3 (rationals, points, segments, rectangles)
- **Verify**: pick *two* representations for rectangles and write the same
  perimeter/area functions over both without changing the function bodies.

### 2.2 Hierarchical Data and the Closure Property
- **Read**: pp. 113–151
- **Exercises**: 2.17–2.23 (list ops), 2.24–2.32 (trees), 2.33–2.43
  (sequences as conventional interfaces), 2.44–2.52 (picture language —
  some optional)
- **Verify**: implement `accumulate`, `flatmap`, and the
  enumerate/map/filter/accumulate pipeline. Solve one new problem with it
  unprompted.

### 2.3 Symbolic Data
- **Read**: pp. 152–185
- **Exercises**: 2.53–2.58 (symbolic differentiation), 2.59–2.66 (sets
  with different reps), 2.67–2.72 (Huffman trees)
- **Verify**: implement symbolic differentiation, then simplify the
  output. Note: this is when you'll feel SICP's pull most strongly toward
  Lisp-style code; do it in Julia using symbols and lists, and notice
  what's awkward — that awkwardness is data.

### 2.4 Multiple Representations for Abstract Data
- **Read**: pp. 186–199
- **Exercises**: 2.73–2.76 (data-directed dispatch)
- **Verify**: this section is the philosophical ancestor of Julia's
  multiple dispatch. Implement the data-directed scheme, then re-implement
  it natively using Julia's multiple dispatch. Compare. Write a 1-page
  comparison in `notes/2.4-dispatch.md`.

### 2.5 Systems with Generic Operations
- **Read**: pp. 200–229
- **Exercises**: 2.77–2.86 (generic arithmetic), 2.87–2.97 (polynomials)
  (the polynomials are heavy; do at least 2.87, 2.88; rest optional)
- **Verify**: a tower of types (integer ⊂ rational ⊂ real ⊂ complex)
  with generic add/mul/etc. Compare to how Julia's `Number` hierarchy
  works under the hood.

## Chapter 3 — Selected sections

### 3.1 Assignment and Local State
- **Read**: pp. 232–249
- **Exercises**: 3.1–3.8 (state, environments)
- **Verify**: explain unprompted what "referential transparency" means and
  why losing it complicates reasoning. Give one concrete example from your
  own exercise solutions.

### 3.4 Concurrency
- **Read**: pp. 290–305
- **Exercises**: 3.38–3.49 (serialisers, deadlock, etc.) — do in Scheme
- **Verify**: write the bank-account-with-serialiser example. Then,
  separately, implement the same idea in Julia using `Channel`s or
  `ReentrantLock`. Note where the SICP abstractions and Julia primitives
  match up and where they don't.

### 3.5 Streams
- **Read**: pp. 305–355
- **Exercises**: 3.50–3.62 (stream basics), 3.63–3.76 (signal-processing
  view) — do in Scheme; for the signal-processing view, then re-implement
  one or two examples in Julia using `Iterators.Stateful` or
  `Channel`-based generators.
- **Verify**: explain the difference between SICP-streams and Julia
  iterators in 3 sentences. Note where lazy-by-default vs lazy-by-opt-in
  changes the API.

## Phase 1 exit criteria

You've finished Phase 1 when:

1. All "Verify" boxes above are checked off in `JOURNAL.md`.
2. You can write a one-page document titled "What I learned from SICP"
   without it being padded.
3. At least three concepts you initially marked `[shaky]` are now
   confidently held (verified by concept-quiz across multiple sessions).
4. You've made at least one `[surfaced]` misconception that was caught
   and resolved.

If you finish in 4 months: you're going hard. If 6: normal pace. If you're
past 8 months and not done, journal-review what's slowing you down — it's
usually that you've been doing exercises without rereading the
corresponding section, or doing too many optional exercises.
