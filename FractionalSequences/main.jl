include("../includes.jl")

using Printf

using .PrimeSieve
using .QuadraticResidue

function w_naive(k)
    x, y = 1, k - 1
    while y > 1
        x, y = x + 1, y - 1
        g = gcd(x, y)
        x, y = fld(x, g), fld(y, g)
    end
    return x
end

function largest_prime_sieve(limit)
    largest_prime = [0 for _ in 1:limit]
    for p in 2:limit
        if largest_prime[p] == 0
            for k in p:p:limit
                largest_prime[k] = p
            end
        end
    end
    return largest_prime
end

function tonelli_shanks_sieve(limit)
    calc = PrimeSieve.Calculator(limit)
    residuals = [k^2 - k + 1 for k in 1:limit]
    largest_prime = [0 for _ in 1:limit]
    for p in calc.primes
        if p == 2
            continue
        end
        value = mod(powermod(fld(p - 1, 2), 2, p) - 1, p)
        solution = QuadraticResidue.tonelli_shanks(value, p)
        if isnothing(solution)
            continue
        end
        a, b = solution
        x, y = mod(a - fld(p - 1, 2), p), mod(b - fld(p - 1, 2), p)
        if x == 0
            x = p
        end
        if y == 0
            y = p
        end
        for k in x:p:limit
            largest_prime[k] = p
            while mod(residuals[k], p) == 0
                residuals[k] = fld(residuals[k], p)
            end
        end
        for k in y:p:limit
            largest_prime[k] = p
            while mod(residuals[k], p) == 0
                residuals[k] = fld(residuals[k], p)
            end
        end
    end
    for k in 1:limit
        if residuals[k] > 1
            largest_prime[k] = residuals[k]
        end
    end
    largest_prime[1] = 0
    return largest_prime
end

function main()
    # Problem parameters
    n = 2 * 10^6

    # Algorithm parameters

    # Solution
    largest_prime_first = largest_prime_sieve(n + 1)
    largest_prime_second = tonelli_shanks_sieve(n + 1)

    result = 0
    for k in 1:n
        w = 1
        w = max(w, largest_prime_first[k + 1])
        w = max(w, largest_prime_second[k])
        result += w - 1
    end
    return result
end

@time println(main())
