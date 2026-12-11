#!/usr/bin/env python3
"""Reference workloads matching benchmarks/mozhi.mz."""

def mix_value(n):
    return ((n * 31) + 17) % 997

def call_step(n):
    a = n * n
    b = a + (n * 3)
    return b % 1009

def loop_workload(iterations):
    total = 0
    for i in range(iterations):
        total += mix_value(i)
    return total

def call_workload(iterations):
    total = 0
    for i in range(iterations):
        total += call_step((i % 97) + 1)
    return total

def prime_count(limit):
    count = 0
    for n in range(2, limit + 1):
        is_prime = True
        divisor = 2
        while divisor * divisor <= n:
            if n % divisor == 0:
                is_prime = False
                break
            divisor += 1
        if is_prime:
            count += 1
    return count

def fibonacci(n):
    if n <= 1:
        return n
    return fibonacci(n - 1) + fibonacci(n - 2)

if __name__ == "__main__":
    print("loop=", loop_workload(100000))
    print("function_calls=", call_workload(100000))
    print("prime_count=", prime_count(5000))
    print("fibonacci=", fibonacci(20))
