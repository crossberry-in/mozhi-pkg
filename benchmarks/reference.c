#include <stdio.h>

static long long mix_value(long long n) {
    return ((n * 31) + 17) % 997;
}

static long long call_step(long long n) {
    long long a = n * n;
    long long b = a + (n * 3);
    return b % 1009;
}

static long long loop_workload(long long iterations) {
    long long total = 0;
    for (long long i = 0; i < iterations; ++i) {
        total += mix_value(i);
    }
    return total;
}

static long long call_workload(long long iterations) {
    long long total = 0;
    for (long long i = 0; i < iterations; ++i) {
        total += call_step((i % 97) + 1);
    }
    return total;
}

static long long prime_count(long long limit) {
    long long count = 0;
    for (long long n = 2; n <= limit; ++n) {
        int is_prime = 1;
        for (long long divisor = 2; divisor * divisor <= n; ++divisor) {
            if (n % divisor == 0) {
                is_prime = 0;
                break;
            }
        }
        if (is_prime) ++count;
    }
    return count;
}

static long long fibonacci(long long n) {
    if (n <= 1) return n;
    return fibonacci(n - 1) + fibonacci(n - 2);
}

int main(void) {
    printf("loop=%lld\n", loop_workload(100000));
    printf("function_calls=%lld\n", call_workload(100000));
    printf("prime_count=%lld\n", prime_count(5000));
    printf("fibonacci=%lld\n", fibonacci(20));
    return 0;
}
