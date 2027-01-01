# 06 · Services, layers and typed effects (20 min)
The key Blood idea: a function explicitly states the service it needs. A layer implements the service and a provide block wires it in. In C you might pass a context pointer plus a callback table; here the interface, wiring and capability requirements are typed.

```blood
fn timestamp() -> u64 needs { std.sys.Clock } {
    std.sys.Clock.now()
}
test "clock" {
    provide { std.sys.Clock.Fixed } {
        assert timestamp() == 0
    }
}
```

## Your tasks
1. Read the same `Meter` interface implemented by `Low` and `High`. Implement `needs_alert` by reading the meter and returning true on or above the supplied limit.
2. Wire the low layer in `check_with_low` using `provide`. Its caller need not declare Meter.
3. Temporarily remove the `needs` clause from the first function or remove the provide block from the wrapper; inspect the compiler error, then restore.
4. Add a third layer and test the exact threshold boundary without editing the business logic.

Run `blood test`. This is dependency injection without threading a device pointer through every call. Real external services include the filesystem, clocks and network; no real hardware is accessed here.
