# Mozhi Speed

A tiny Mozhi package for measuring real command-line execution time with a repeatable workload.

## Install

```sh
mz install github:crossberry-in/mozhi-pkg
```

This repository is now the Speed package. The previous package-manager implementation and its installer/docs have been intentionally replaced as requested.

## One-line speed test

From the repository root, run:

```sh
/usr/bin/time -f 'elapsed=%e s | user=%U s | sys=%S s | max-rss=%M KB' mz run examples/one-line.mz
```

This measures the full Mozhi process startup and execution, not just the arithmetic function. Run it several times and compare the median; the first run may include filesystem/cache effects.

## Use as a package

```mozhi
import speed
echo(speed.workload(1000))
```

The exported workload is deterministic and side-effect free. It is a small smoke workload, not a claim of a universal language benchmark.

## Repeatable samples

```sh
for i in 1 2 3 4 5; do /usr/bin/time -f '%e' mz run examples/one-line.mz; done
```

Record the Mozhi version, device, operating mode, and whether the run is cold or warm. Compare the same workload and runtime mode only.

## Current scope

- Mozhi source package (.mz).
- One-line shell benchmark command.
- Deterministic arithmetic workload.
- No fabricated timing API or unsupported runtime features.
- Benchmark results must be collected on the target device; this commit does not claim that a benchmark was executed remotely.

## License

MIT
