include("../includes.jl")

using Printf

using .PrimeSieve

function main()
    # Problem parameters
    n = 1000
    m = 1000
    s = 999_999_001

    # Algorithm parameters

    # Solution
    calc = PrimeSieve.Calculator(n)

    result = 0

    k = length(calc.primes)
    counts = zeros(Int64, k)

    # superduperfactorial
    for i in 1:n
        # superfactorial
        for j in 1:i
            # Calculate multiplicity of each prime
            # in the factorial of j!
            for r in 1:k
                p = calc.primes[r]
                if p > j
                    break
                end
                p_acc = p
                while p_acc <= j
                    counts[r] += fld(j, p_acc)
                    p_acc *= p
                end
            end
        end
    end

    result_poly = zeros(Int64, m)
    result_poly[0 + 1] = 1
    for r in 1:k
        # Compute the element for this polynomial
        p = calc.primes[r]
        prime_poly = zeros(Int64, m)
        p_acc = 1
        for t in 0:counts[r]
            prime_poly[mod(t, m) + 1] = mod(prime_poly[mod(t, m) + 1] + p_acc, s)
            p_acc = mod(p * p_acc, s)
        end
        # Multiply the element by the result polynomial
        prod_poly = zeros(Int64, m)
        for i in 0:(m - 1)
            for j in 0:(m - 1)
                term = mod(result_poly[i + 1] * prime_poly[j + 1], s)
                prod_poly[mod(i + j, m) + 1] = mod(prod_poly[mod(i + j, m) + 1] + term, s)
            end
        end
        result_poly = prod_poly
    end
    result = result_poly[0 + 1]

    return result
end

@time println(main())
