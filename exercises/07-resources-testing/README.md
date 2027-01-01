# 07 · Linear resources, defer and property testing (14 min)
Like a POSIX file descriptor in C, some resources must be closed exactly once. Blood calls these linear types. `defer` registers cleanup for structured exits, including propagated errors (not traps). Use `move` when surrendering a handle. With an in-memory filesystem the tests never write to the host disk.

```blood
let fd: std.os.Fd = std.sys.Fs.open(path, std.sys.OpenHow.Truncate)?
defer std.sys.Fs.close_quiet(move fd)
```
The read-only handle can be used until cleanup. `std.sys.Fs.write_all(fd, line)?` writes and propagates any failure.

## Your tasks
1. Implement `write_line` with open, deferred cleanup and write. Remove cleanup temporarily and observe the linear-resource refusal; restore it.
2. Clamp `normalize` to at most 100. The property test draws values using a tape and checks range and idempotence, not just a few hand-picked examples.
3. Run `blood test`; optionally run `blood test --engine vm -k "normalization property" --fuzz 100`. Intentionally break normalize, observe a counterexample and restore it.

Wrap up: compare ownership, linear handles, declared failures, and test service injection with equivalent C contracts. Where do you see the biggest productivity win?
