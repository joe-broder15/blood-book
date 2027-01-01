# 02 · Structs, methods and tagged unions (15 min)
Blood has structs and namespaced functions rather than classes. A function named `T.f` taking a `T` first can be called as `value.f()`. `mut` on the receiver means exclusive mutation. Use associated functions like `T.new()` as constructors.

```blood
struct Point { x: i64, y: i64 }
fn Point.shift(mut p: Point, dx: i64) { p.x += dx }
```

Unlike a C union, a Blood enum carries a tag and pattern matching checks the variants. For example `match flag { .Some(n) => n, .None => 0 }` handles both variants of an Option. The interpolated string `"value: $n"` prints a number.

## Your tasks
1. Implement `Counter.add` and `Counter.value`. Observe how the tests invoke methods.
2. Implement `describe`: pattern-match the three variants. Produce "missing", "sample: 42" for a sample of 42, and "error: 7" for error code 7.
3. Temporarily omit a match arm and inspect the diagnostic; restore it.

Run `blood check` and `blood test`. Ask yourself: instead of a struct with an enum tag and manually synchronized union fields in C, what does the compiler enforce here?
