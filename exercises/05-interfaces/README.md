# 05 · Generics and interfaces (14 min)
A trait describes operations a type must implement; generic functions require the trait. This resembles a C interface using a struct of function pointers, except the concrete type and implementation are resolved statically for this exercise. There is no class inheritance or `dyn Trait` here. Use an enum for heterogeneous values or a service for scoped dependencies.

## Your tasks
1. Implement area for squares and rectangles.
2. In `total_area<T: Area>`, sum via the trait operation; do not inspect concrete fields.
3. Add a third type, Triangle, with integral base × height / 2 area. Write a test for your implementation.
4. Try passing an array of integers to `total_area`; inspect the diagnostic, then remove it.

Run `blood test`. The reference solution only covers the two supplied types; the third is yours.
