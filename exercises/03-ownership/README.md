# 03 · Ownership and views (18 min)
The difference from C is not just nicer syntax. The compiler checks who owns storage and which borrows remain live. A normal parameter is read-only, `mut x: T` is an exclusive mutable borrow, and `move x: T` transfers ownership. Direct calls mark mutation/transfer explicitly. No tracing GC or implicit reference counting for ordinary owned buffers.

```blood
fn add(mut dst: Vec<str>, move text: str) { dst.push(move text) }
// add(mut names, move name) transfers ownership of name into names.
fn prefix(s: str) -> view str from { s } { s[0..1] }
```
A view lends storage, not ownership; `clone()` makes an independent copy. The last use of a view can end its borrow. `s.chars()` iterates Unicode scalars; the exercises restrict inputs to ASCII so one character is one byte. A space is scalar 32.

## Your tasks
1. Return a borrowed slice for `first_word` (up to the first ASCII space, or full string; empty permitted). No allocation.
2. Implement `append_name` with a move into the vector.
3. Implement `copy_first`: `.None` if empty, otherwise an owned clone of the first string.
4. In the second test, temporarily use `value` after handing it to `append_name`. Run `blood check` or the test to see the ownership refusal, then remove the extra use.

Run `blood test`. Unlike C, these signatures express borrowing, transfer and lifetime relationships without a separate prose contract.
