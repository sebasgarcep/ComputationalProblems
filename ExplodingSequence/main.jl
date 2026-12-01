include("../includes.jl")

using Printf

using .PrimeSieve
using .QuadraticResidue

# Calculate (a+bx)^e mod p
# where x^2 = 13
function binary_exp_modp_13(a::Int128, b::Int128, e::Int128, p::Int128)
    c, d = Int128(1), Int128(0)
    while e > 0
        if e & 1 == 1
            c, d = multiply_modp_13(a, b, c, d, p)
        end
        a, b = multiply_modp_13(a, b, a, b, p)
        e = e >> 1
    end
    return c, d
end

# (a + bx)(c + dx) = (ac + 13bd) + (bc + ad)x
function multiply_modp_13(a::Int128, b::Int128, c::Int128, d::Int128, p::Int128)
    u = mod(mod(a * c, p) + mod(Int128(13) * mod(b * d, p), p), p)
    v = mod(mod(b * c, p) + mod(a * d, p), p)
    return u, v
end

function calc_a(n::Int128, p::Int128)
    if QuadraticResidue.legendre_symbol(13, p) == 1
        e_mod = p - Int128(1)
    else
        e_mod = p^2 - Int128(1)
    end

    e = powermod(Int128(2), n - Int128(1), e_mod)

    # [(p+1)/2] * 2 = 1 (mod p)
    inv_2 = fld(p + Int128(1), Int128(2))
    val = powermod(inv_2, e, p)

    # The terms associated with sqrt(13) cancel out
    u, _ = binary_exp_modp_13(Int128(11), Int128(3), e, p)
    v, _ = binary_exp_modp_13(Int128(11), p - Int128(3), e, p)

    b = mod(val * mod(u + v, p), p)

    a = mod(invmod(Int128(6), p) * (b - Int128(5)), p)
    return a
end

function main()
    # Problem parameters
    x = Int128(10^9)
    y = Int128(10^7)
    n = Int128(10^15)

    # Algorithm parameters

    # Solution
    limit = isqrt(x + y)

    sieve = PrimeSieve.Calculator(Int64(limit))

    segment = [true for _ in Int128(0):y]
    for p in sieve.primes
        offset = mod(x, p)
        if offset > 0
            offset = p - offset
        end
        for k in offset:p:y
            segment[k + 1] = false
        end
    end

    result = 0
    for i in Int128(0):y
        if segment[i + 1]
            p = x + i
            result += calc_a(n, p)
        end
    end
    return result
end

@time println(main())
