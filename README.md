# Mozhi Speed

A repeatable benchmark package for Mozhi. It includes scalar arithmetic, loop throughput, function-call overhead, prime-number work, and recursive Fibonacci workloads.

## Install

```sh
mz install github:crossberry-in/mozhi-pkg
```

Use the package from a Mozhi program:

```mozhi
import speed

echo(speed.workload(1000))
echo(speed.loop_workload(100000))
echo(speed.call_workload(100000))
echo(speed.prime_count(5000))
echo(speed.fibonacci(20))
```

The original `speed.workload(n)` API is retained.

## Run the full Mozhi suite

From a clone of this repository, with the package installed:

```sh
mz run benchmarks/mozhi.mz
```

Or run the larger demonstration:

```sh
mz run examples/full-suite.mz
```

## Repeatable timing

The one-line timing command measures the complete `mz` process, including startup and script execution:

```sh
/usr/bin/time -f 'elapsed=%e s | user=%U s | sys=%S s | max-rss=%M KB' mz run benchmarks/mozhi.mz
```

Run the complete suite repeatedly:

```sh
RUNS=5 sh benchmarks/run.sh
```

The script measures Mozhi, Python, and (when a C compiler is installed) optimized C. C compilation is excluded from the measured execution time. Missing runtimes are skipped.

## Workloads

| Workload | What it exercises |
|---|---|
| `workload` | Scalar integer arithmetic |
| `loop_workload` | Loop and arithmetic throughput |
| `call_workload` | Repeated function calls |
| `prime_count` | Nested loops, modulo, branching |
| `fibonacci` | Recursion and function dispatch |

The Python and C reference implementations use the same workload formulas and iteration counts. They are useful local comparison baselines, not a claim that different runtimes or compiler settings are identical.

## Fair comparison notes

- Use the same device, power mode, and background workload.
- Record the `mz`, Python, and C compiler versions.
- Run at least five samples; compare the median, not just the fastest result.
- Keep cold-start and warm-start measurements separate.
- The displayed elapsed time includes process startup. It is not a microbenchmark of the package function alone.
- C is compiled with `-O2`; this is an optimized native reference, while Mozhi and Python use their normal command-line execution modes.
- Do not compare results collected on different devices as if they were directly equivalent.

## Validation status

The package source and benchmark files are committed, but the complete suite must be run on the target device with its installed Mozhi runtime. Repository updates do not prove that the runtime has executed every new loop or recursion test.

## License

MIT
