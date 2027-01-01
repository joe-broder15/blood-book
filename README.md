# Blood Book: Blood in two hours

A practical tour for an experienced C programmer. The goal is to understand what changes when the compiler knows about ownership, resources, errors, and dependencies, rather than to relearn control flow. Every lesson has a short explanation, an unfinished implementation, and tests that tell you when it works. You write the answers.

**Version:** Blood **0.0.30**. It is early pre-alpha and its syntax and APIs can change without backward compatibility; each package pins this version. [Release notes](https://github.com/anomalyco/blood/releases/tag/v0.0.30) · [Official documentation](https://github.com/anomalyco/blood/tree/v0.0.30/docs/guide).

## 0. Setup and first run (10 min)

### Recommended: Nix (x86_64 Linux, including NixOS)

With Nix flakes enabled, nothing needs to be installed globally. The flake
pins Blood 0.0.30 and the native LLVM/Clang toolchain. The first
`nix develop` downloads the dependencies and rebuilds Blood's standard
library to match the Nix-patched compiler; subsequent shells reuse the
Nix store.

```sh
git clone https://github.com/joe-broder15/blood-book.git
cd blood-book
nix develop
blood --version
clang --version

cd exercises/01-basics
blood run
blood check
blood test
```

You can use the same shell for every lesson. The package manifests and
flake both pin the version, so don't run `blood update` inside the shell.
The flake targets x86_64-linux; the release requires an x86-64-v3 CPU.
If you are on another platform, follow the manual path below.

### Alternative: existing Blood installation

Install Blood following the [upstream installation instructions at the pinned release](https://github.com/anomalyco/blood/blob/v0.0.30/README.md).
Use Blood 0.0.30 and Clang 16 or newer (on Linux x86-64), then follow the
same clone and lesson commands above, skipping `nix develop`.

You should see `Blood Book is ready. Run blood test to start.` from the native executable. The initial **tests should fail**; the compiler should accept the starter files. Each exercise is an independent Blood package with no third-party dependencies.

## Your two-hour route

| Time | Lesson | What you practice |
| ---: | --- | --- |
| 10 min | Setup (above) | Toolchain, check, run, test |
| 12 min | [01 — Basics](exercises/01-basics/) | Functions, locals, arrays, slices, loops |
| 15 min | [02 — Data modeling](exercises/02-data-modeling/) | Structs, methods, tagged unions, pattern matching |
| 18 min | [03 — Ownership](exercises/03-ownership/) | Read and mut borrows, moves, views, cloning |
| 17 min | [04 — Errors](exercises/04-errors/) | Length-prefix parser, typed failure, Option, refinement |
| 14 min | [05 — Interfaces](exercises/05-interfaces/) | Traits, impls and static dispatch |
| 20 min | [06 — Effects](exercises/06-effects/) | Services, interchangeable layers, dependency injection |
| 14 min | [07 — Resources and testing](exercises/07-resources-testing/) | Linear file handles, defer, in-memory I/O, properties |
| **120 min** | | |

## How to work
- Open **exercise.blood** for self-contained instructions, expected behavior and syntax hints. The lesson README offers extra context. Edit the implementations, not the supplied tests (except temporary experiments and writing optional tests).
- Run `blood check` for syntax, types and ownership; run `blood test` for behavior. Most pure tests can run with `blood test --engine vm` without Clang, but lesson 7's file-handle test needs native execution.
- From the repository root, use `./lesson 03` to check and test that lesson (or enter its directory and run the commands directly).
- Move on as soon as the supplied tests pass; the experiment prompts are there to make you see why a compiler rule exists. Timebox each one.
- If stuck, read `blood guide language` or the relevant topic below. The separate [solutions](solutions/) directories contain working implementations, not extra tasks. Avoid reading until you have attempted the exercise.
- To run reference solutions, use `./lesson 03 --solution`. Use `./lesson all --solution` to verify the entire answer key.

## C to Blood cheat sheet

| Familiar C idea | Blood equivalent |
| --- | --- |
| pointer + length | borrowed slice `[T]` |
| `struct` plus free functions | `struct` and `fn Type.method` |
| tagged union + switch | `enum` and exhaustive `match` |
| const pointer / mutable pointer / transfer convention | `x: T` / `mut x: T` / `move x: T` |
| malloc/free with manual alias discipline | owned values, borrowing, explicit clone or move |
| sentinel / errno / return code | `Option<T>`, `Result<T,E>`, `fails { E }` |
| callback table and context pointer | generic trait, or service with layers |
| resource cleanup label | linear handles and `defer` |
| manually stub I/O or clock | `needs` + `provide` |
| assert + manually generated test cases | built-in tests, seeded/tape tests |

Blood's constraints are not the same as formal proof of arbitrary program correctness. Some checks are static (ownership, service wiring); others trap at runtime (bounds, arithmetic, refinement/contract violations). Tests exercise behavior rather than proving all executions.

## After the two hours (optional)
- [Concurrency](https://github.com/anomalyco/blood/blob/v0.0.30/docs/guide/concurrency.md): scopes, fork/join, cancellation and deterministic test tasks.
- [FFI](https://github.com/anomalyco/blood/blob/v0.0.30/docs/guide/ffi.md): declare C symbols using an extern service and explicit manifest permissions.
- [Native packages](https://github.com/anomalyco/blood/blob/v0.0.30/docs/guide/packages.md): dependency source control, package capabilities, and compile-time code generation such as `@derive`.
- Browse library signatures via `blood map --sig std.Vec` and `blood show --docs std.sys.Fs.open`.
- Useful offline guides: `blood guide ownership`, `blood guide effects`, `blood guide testing`, `blood guide traps`.

This workbook intentionally uses small deterministic examples rather than a production system. Native Blood crypto/TLS are unaudited; consult upstream before using the language in security-sensitive software.
