# 01 · Basics (12 min)
You know loops and arithmetic already. Learn Blood's syntax, not programming from scratch.

In C a slice is a pointer and a length. Blood's `[u64]` is a read view with a length; `[u64; 3]` is a fixed array. A `let` local is mutable. A function's final expression is its result; `return` is available too. Literal types can be explicit (`7u64`). Arithmetic and indexing are checked rather than silently overflowing or reading outside the slice.

Example:
```blood
fn count_positive(values: [i64]) -> u64 {
    let count: u64 = 0
    for n in values {
        if n > 0 { count += 1 }
    }
    count
}
```

## Your tasks
1. Implement `sum_even` in `exercise.blood`. Sum only even elements; empty input returns zero.
2. Implement `classify`: 0 → "zero", 1–9 → "small", 10+ → "large". Use an if-expression.

Check with `blood check` and then `blood test`. The tests are already written. Compare with an equivalent C function: which signature needs a separate length?
