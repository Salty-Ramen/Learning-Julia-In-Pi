# Lesson 0: Orientation

## What this course is

This is a disciplined path through SICP using Julia. The goal is not simply to learn Julia syntax; it is to learn how to design abstractions and reason about programs.

## Your first session

1. Read `README.md`.
2. Read `COURSE.md`.
3. Start Julia in this directory:

   ```bash
   julia --project=.
   ```

4. Install dependencies:

   ```julia
   using Pkg
   Pkg.instantiate()
   ```

5. Run tests:

   ```julia
   using Pkg
   Pkg.test()
   ```

6. Open `phase1/chapter1/exercises.jl` and do the setup check.

## How to ask the tutor for help

Good requests:

- "Quiz me on the substitution model."
- "Here is my attempt at exercise 1.3. What is the first thing wrong?"
- "Can you give me a small hint without code?"
- "What is the Julia syntax for an anonymous function?"
- "Run my tests and ask me a question about the failing line."

Avoid:

- "Give me the solution to exercise 1.11."
- "Write the whole function for me."

The tutor has been instructed not to solve SICP exercises for you.

## First review quiz

Before starting Chapter 1, answer in your notes:

1. Why might a course use a small language or a carefully chosen subset of a language to teach programming?
2. What is the difference between learning syntax and learning an evaluation model?
3. What do you expect to be hard about translating SICP from Scheme to Julia?

## Next

Read `lessons/01_sicp_julia_primer.md`, then begin SICP 1.1.
