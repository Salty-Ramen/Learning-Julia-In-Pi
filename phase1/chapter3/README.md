# SICP Chapter 3: State, Concurrency, and Streams

## Required sections

- 3.1 Assignment and Local State — mainly Julia.
- 3.4 Concurrency: Time Is of the Essence — concept-first; Scheme examples may be clearer.
- 3.5 Streams — concept-first; compare Scheme delayed evaluation with Julia iterators/lazy patterns.

## Julia focus

- Closures that capture mutable state.
- `let` blocks and local bindings.
- Mutable structs and arrays.
- Tasks/channels/threads as later comparisons, not the first conceptual model.
- Iterators and lazy computation.

## Milestone questions

1. Why does assignment force us beyond the simple substitution model?
2. What is shared state?
3. How can two individually correct operations interfere?
4. What does laziness buy us when representing infinite sequences?
