# Phase 2 — Project-Driven Julia + Research Modelling

Three projects, ~3–4 months at 5–10 hrs/week. Project 3 has two syllabi
(3A and 3B); pick when you arrive.

## What this phase is for

After SICP you can think about programs. Phase 2 installs three things:
1. Julia as a language (multiple dispatch, type system, performance model,
   package structure).
2. Numerical literacy (floating point, conditioning, stability).
3. The scientific Julia stack — enough to read modelling papers and write
   small models.

What's deliberately NOT in Phase 2: web/GPU/deep-learning, distributed
computing, metaprogramming-as-feature, Plots.jl tour, DataFrames.jl tour.
Those are libraries you'll learn when a project demands them.

## Numerical reality check (running thread)

Whenever you write something math-y, the agent will ask: could this
overflow? Underflow? Cancel catastrophically? Does conditioning depend on
input scale? You're building the habit by being asked.

## Discipline

Hard Socratic still applies. Project work has more "syntax help" by
volume because Julia idiom IS substantive — that's the open carve-out.
Conceptual questions ("why is my solver unstable", "why does my MCMC not
mix") get questioned, not answered.

---

## Project 1 — Lotka-Volterra Predator-Prey (~3 weeks)

The classical ODE you can simulate, fit, and visualise. Forces you to learn
Julia basics, types, multiple dispatch, floating-point stability, the
DiffEq ecosystem.

### P1.1 By-hand Euler (1 week)
- Write a struct `LVParams` with fields α, β, γ, δ.
- Write `step_euler(state, params, dt)` that returns the next state.
- Simulate for 100 time units with dt=0.01.
- Plot population vs time and the phase-space (X-Y) trajectory.
- **Verify**: the phase trajectory should be a closed loop. Is yours?
  Why or why not?

### P1.2 By-hand RK4 (3–4 days)
- Implement RK4 in 30 lines or fewer.
- Compare to your Euler solution at the same `dt`. Then compare both at
  `dt=0.001` and `dt=0.1`.
- **Verify**: at what step size does Euler visibly drift? RK4? Why does
  one tolerate a larger step?
- **Verify**: can you state the error order of each method and reproduce
  it experimentally (halve dt, see by what factor error shrinks)?

### P1.3 DifferentialEquations.jl (1 week)
- Re-solve LV using `DifferentialEquations.jl` with default Tsit5 solver.
- Compare timing, accuracy, and code clarity to your hand RK4.
- Try `Rodas5` (stiff solver) and explain when you'd use it (LV isn't
  stiff; pick a contrived stiff variant to see the difference).
- **Verify**: write a 1-page note on what the library is doing that you
  weren't doing — adaptive step size, error control, dense output.

### P1.4 Polish (3–4 days)
- Make it a proper Julia package (`Pkg.generate`, src/, test/).
- Test suite: conservation of <something>, reproducibility from seed.
- Doc strings on all public functions.
- **Verify**: clone fresh, run `Pkg.test(...)`, all green.

### P1 exit criteria
- All `Verify` items checked.
- Package layout confirmed.
- You can explain RK4 to a hypothetical confused friend in 5 minutes.

---

## Project 2 — Bayesian Linear Regression (~5 weeks)

Forces you to learn Distributions.jl, sampling fundamentals,
log-probabilities, MCMC mechanics, Turing.jl's macro-driven API.

### P2.1 The math by hand (1 week)
Before writing code: derive (on paper) the posterior of a Gaussian linear
model with conjugate priors. Write your derivation in `notes/derivation.md`
in your own words. The agent will check this — the math, not just the code.

### P2.2 Conjugate posterior in Julia (1 week)
- Implement the analytic posterior given known noise σ.
- Generate synthetic data, recover parameters, verify the posterior covers
  the true value.
- **Verify**: plot the joint posterior over (slope, intercept). Does it
  look the way you derived?

### P2.3 Metropolis-Hastings by hand (1.5 weeks)
- Implement MH from scratch. Symmetric proposal, log-prob arithmetic
  (NEVER multiply raw probabilities; use logs throughout).
- Run on the same problem. Verify it converges to the analytic posterior.
- Compute and plot effective sample size, trace plots, autocorrelation.
- **Verify**: deliberately use a too-small step size; what happens? Too
  large? Find the right step size by tuning. Document what you observed.
- **Numerical reality check**: where in your code did you almost work
  with raw probabilities? Why is that bad?

### P2.4 Turing.jl (1 week)
- Re-do the same problem with Turing.jl. ~10 lines of `@model` macro.
- Compare: speed, ESS per second, code complexity.
- **Verify**: explain in 1 paragraph what `@model` is doing — what code
  does it generate? Read the Turing.jl source for `@model` and
  `assume`/`observe` to find out.

### P2.5 Hierarchical extension (4 days)
- Extend to a hierarchical model: groups with shared but varying slopes.
- This is where Bayesian beats frequentist most clearly.
- **Verify**: produce a posterior predictive plot.

### P2 exit criteria
- Math derivation correct (agent verifies against text).
- Both hand-MH and Turing solutions converge to same posterior.
- Hierarchical extension fits.
- You can explain "why log-probabilities" without prompting.

---

## Project 3 — TWO SYLLABI

Pick one when you arrive at this point. Both build on Projects 1+2.

### Syllabus 3A — SciML Parameter Inference + Sensitivity (+ optional UDE coda)

Goal: become well-rounded in the SciML ecosystem by composing 4–5 of its
packages on a single end-to-end task.

#### 3A.1 Forward problem, redux (3–4 days)
Take your LV model from Project 1. Re-implement using DifferentialEquations.jl
with explicit parameter struct. This is now the "true" model.

#### 3A.2 Frequentist parameter fit (1 week)
- Generate noisy data from your LV model.
- Use `Optimization.jl` + `OptimizationOptimJL` to fit parameters by
  minimising sum-squared-residual.
- **Verify**: try multiple optimisers (BFGS, Nelder-Mead, particle swarm).
  Compare convergence and final fit. Write up.
- **Numerical reality check**: how does the loss landscape look? Plot it
  in 2D for two parameters held fixed. Identifiability concerns?

#### 3A.3 Sensitivities (1.5 weeks)
- Use `SciMLSensitivity.jl` to compute gradients of loss w.r.t. parameters
  through the ODE solver.
- Forward sensitivity vs adjoint sensitivity: implement both, compare.
- **Verify**: numerically check the sensitivity gradient against a
  finite-difference gradient. Match within tolerance.
- **Verify**: explain when you'd use forward vs adjoint and why. Write
  this in `notes/sensitivity.md`.

#### 3A.4 Bayesian fit with Turing + DiffEq (1 week)
- Same problem, Bayesian. Turing.jl model that calls a DiffEq solve inside.
- Use NUTS. This is non-trivial — autodiff through ODE solves needs care.
- **Verify**: posterior covers true parameters. Compare to Project 2's
  fit-quality but on a non-trivial forward model.

#### 3A.5 Optional UDE coda (1 week — only if you've finished above quickly)
- Replace one term in LV with a small Lux.jl neural network.
- Train it to recover the missing dynamics from data.
- This is the SciML flagship idea ("scientific machine learning").
- **Verify**: NN learns something close to the term you removed. Plot
  neural-net output vs true term across input range.

#### 3A exit criteria
- Frequentist fit works, gradients verified.
- Bayesian fit posterior is sensible.
- (If coda) UDE recovers the missing term.
- You can name the SciML packages you used and what each one does.

### Syllabus 3B — ModelingToolkit Symbolic-Numeric Workflow

Goal: master Julia's distinctive symbolic-first approach to scientific
computing. Narrower than 3A but deeper in one area.

#### 3B.1 LV in MTK (1 week)
- Re-build LV in `ModelingToolkit.jl` as a symbolic ODE system.
- Use `structural_simplify`, look at the resulting equations.
- Solve with DifferentialEquations.jl through MTK's interface.
- **Verify**: explain what `structural_simplify` did. What did it
  eliminate or rearrange? Read the simplified system.

#### 3B.2 Index reduction (1 week)
- Build a DAE problem (e.g., a pendulum in Cartesian coordinates with
  constraints). High-index DAE.
- Use MTK's index reduction to convert to a solvable form.
- Solve, plot.
- **Verify**: what's the "index" of a DAE? Why is high index a problem?
  What did MTK do to fix it?

#### 3B.3 Acausal modelling (1.5 weeks)
- Build a multi-component system using MTK's acausal connectors (canonical
  example: electrical circuit, or mass-spring-damper assembly).
- Compose the system from reusable components.
- **Verify**: swap one component for another (different resistor, different
  spring) and re-simulate. The system equations should rebuild.

#### 3B.4 Code generation (4–5 days)
- Use MTK to generate optimised RHS functions.
- Compare runtime to your Project-1-style hand-written RHS.
- **Verify**: how much faster? Where did the speedup come from? Read the
  generated code with `build_function`.

#### 3B.5 Parameter estimation in MTK (1 week)
- Same parameter estimation as 3A, but expressed symbolically.
- Use MTK + Optimization.jl integration.
- **Verify**: same fit, but symbolic. What does symbolic buy you?

#### 3B exit criteria
- LV, DAE, and acausal examples all work.
- You can explain the symbolic-numeric pipeline end-to-end.
- You can read generated code and identify what was optimised.

---

## Phase 2 exit criteria (regardless of 3A/3B choice)

1. Three projects complete, each as a proper Julia package.
2. Test suites pass. Repos are reproducible (Project.toml + Manifest.toml).
3. You've written at least one note on a numerical-reality-check moment.
4. You can name and explain the role of: DifferentialEquations.jl,
   Distributions.jl, Turing.jl, plus the project-3 packages you used.
5. JOURNAL has documented at least 5 misconceptions surfaced and resolved
   over the course of the projects.
