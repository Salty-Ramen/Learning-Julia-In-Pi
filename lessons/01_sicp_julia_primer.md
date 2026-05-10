# Lesson 1: SICP-to-Julia Primer

This primer gives direct syntax help. It is not an exercise solution sheet.

## Expressions and names

Scheme:

```scheme
(+ 1 2)
(define x 10)
```

Julia:

```julia
1 + 2
x = 10
```

Julia uses infix notation for common arithmetic, but functions can also be called normally:

```julia
+(1, 2)
```

## Procedures / functions

Scheme:

```scheme
(define (square x) (* x x))
(lambda (x) (* x x))
```

Julia:

```julia
square(x) = x * x
x -> x * x
```

Longer Julia form:

```julia
function square(x)
    x * x
end
```

Julia returns the last expression by default.

## Conditionals

Scheme:

```scheme
(if (< x 0) (- x) x)
(cond ((< x 0) 'negative)
      ((= x 0) 'zero)
      (else 'positive))
```

Julia:

```julia
x < 0 ? -x : x

if x < 0
    :negative
elseif x == 0
    :zero
else
    :positive
end
```

Julia symbols use `:name`.

## Local names

Scheme `let`:

```scheme
(let ((a 1)
      (b 2))
  (+ a b))
```

Julia:

```julia
let a = 1, b = 2
    a + b
end
```

Inside functions, ordinary assignment is already local unless declared otherwise.

## Recursion and iteration

Julia supports recursion, but loops are idiomatic too. In SICP Chapter 1, prefer writing recursive or iterative processes as the exercise requests so you can study process shape.

Important: Julia does not guarantee tail-call optimization. Deep tail recursion may overflow. For SICP-scale exercises this is usually fine, but later we may translate tail-recursive processes into loops.

## Pairs, lists, arrays, and tuples

SICP uses pairs and lists pervasively. Julia has several related structures:

- Tuple: fixed-size immutable product, e.g. `(1, 2)`.
- Array/Vector: mutable sequence, e.g. `[1, 2, 3]`.
- Struct: named fields and abstraction barriers.
- Pair: `a => b`, mostly used for mappings, not the same as Scheme cons.

For Chapter 2, do not assume one universal replacement for `cons`. The representation depends on the abstraction being studied.

## Predicates and naming

Scheme convention: `even?`, `null?`.

Julia convention:

```julia
iseven(n)
isempty(xs)
```

User-defined predicate names often start with `is`, `has`, or `can`.

## Equality

Common Julia equality tools:

- `==` checks value equality.
- `===` checks object identity / indistinguishability.
- `isapprox(a, b; atol=...)` checks approximate numeric equality.

For numerical SICP exercises, approximate equality is often the right idea.

## Mutation

Julia assignment:

```julia
x = 1
x = x + 1
```

Mutating function names conventionally end with `!`, such as `push!(xs, x)`.

## Multiple dispatch preview

Julia chooses methods based on argument types:

```julia
area(r::Real) = pi * r^2
area(width::Real, height::Real) = width * height
```

This becomes important in Chapter 2 generic operations and in Phase 2 SciML work.

## Testing small claims

Use the Julia REPL or `Pkg.test()` frequently. A good workflow:

1. Predict the value.
2. Run the expression.
3. Explain any surprise.
