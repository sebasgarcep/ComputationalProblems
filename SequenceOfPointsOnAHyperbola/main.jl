include("../includes.jl")

using Printf

function fast_fibonacci(n, m)
    if n <= 2
        return 1
    end
    s = Int128(n - 2)
    f = Int128(1)
    i, j, k, l = Int128(1), Int128(0), Int128(0), Int128(1)
    a, b, c, d = Int128(1), Int128(1), Int128(1), Int128(0)
    while f <= s
        if s & f != 0
            next_i = mod(mod(i * a, m) + mod(j * c, m), m)
            next_j = mod(mod(i * b, m) + mod(j * d, m), m)
            next_k = mod(mod(k * a, m) + mod(l * c, m), m)
            next_l = mod(mod(k * b, m) + mod(l * d, m), m)
            i, j, k, l = next_i, next_j, next_k, next_l
        end
        f = f << 1
        next_a = mod(powermod(a, 2, m) + mod(b * c, m), m)
        next_b = mod(mod(a * b, m) + mod(b * d, m), m)
        next_c = mod(mod(a * c, m) + mod(c * d, m), m)
        next_d = mod(mod(b * c, m) + powermod(d, 2, m), m)
        a, b, c, d = next_a, next_b, next_c, next_d
    end
    return convert(Int64, mod(i + j, m))
end

function main()
    # Problem parameters
    n = 11^14
    m = 10^9 + 7

    # Algorithm parameters

    # Solution
    if n & 1 == 0
        error("even n not supported. I am lazy")
    end
    if n < 7
        throw(ArgumentError("n must be large enough"))
    end

    f1 = fast_fibonacci(n - 1, m - 1)
    f2 = fast_fibonacci(n - 2, m - 1)

    a_1 = 1
    a_1 = mod(a_1 * powermod(-1, f1, m), m)
    a_1 = mod(a_1 * powermod(3, mod(2 * f1 - 1, m - 1), m), m)

    a_2 = 1
    a_2 = mod(a_2 * powermod(-1, f1, m), m)
    a_2 = mod(a_2 * powermod(2, mod(2 * f1 + 4 * f2 - 2, m - 1), m), m)

    a = mod(a_1 + a_2, m)

    b = 1
    b = mod(b * powermod(2, mod(f1 + 2 * f2 - 2, m - 1), m), m)
    b = mod(b * powermod(3, mod(f1 - 1, m - 1), m), m)

    c_1 = 1
    c_1 = mod(c_1 * powermod(-1, f1 + 1, m), m)
    c_1 = mod(c_1 * powermod(3, mod(1 + 2 * f1, m - 1), m), m)

    c_2 = 1
    c_2 = mod(c_2 * powermod(-1, f1, m), m)
    c_2 = mod(c_2 * powermod(2, mod(2 + 2 * f1 + 4 * f2, m - 1), m), m)

    c = mod(c_1 + c_2, m)

    d = 1
    d = mod(d * powermod(2, mod(f1 + 2 * f2, m - 1), m), m)
    d = mod(d * powermod(3, mod(f1, m - 1), m), m)

    result = mod(a + b + c + d, m)
    return result
end

@time println(main())
