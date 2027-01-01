# 04 · Failures, options and refinements (17 min)
Build a tiny length-prefixed frame parser. Compared to returning -1 plus errno in C, a Blood function can declare the failures it raises. A caller can propagate with `?`, handle them with `try ... catch`, capture a `Result` with `try`, or provide a fallback with `??`. `Option<T>` represents absence; a refinement constrains values and can be checked without trapping.

```blood
@derive(Copy, Show) struct TooLarge { n: u64 }
fn limit(n: u64) -> u64 fails { TooLarge } {
    if n > 32 { fail TooLarge { n } }
    n
}
type Small = u64 where self <= 32
```

## Your tasks
1. Frame byte 0 declares the length of the remaining payload. Return the declared length if it equals actual length. On zero bytes, fail with declared and actual both zero. On mismatch, fail with those two fields. Check the slice length before reading byte 0.
2. Implement the wrapper with `?? 0`.
3. Implement `checked_percent` with the refinement's `check` method. Accept 0–100 inclusive; 101 is absent.
4. Read the test that captures an explicit `Result`. What happens if you call the fallible parser without handling or propagating its failure?

Run `blood test`. Refinements and `requires`/ `ensures` are checked contracts, not general static proofs of correctness. This parser is intentionally small, not a network protocol.
