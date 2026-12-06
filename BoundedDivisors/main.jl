include("../includes.jl")

using Printf
using BitIntegers

using .PrimeSieve

function generate(
    b::Int512,
    m::Int64,
    primes::Vector{Int64},
    counts::Vector{Int64},
    factorizations::Vector{Tuple{Int64, Int512}};
    i::Int64=1,
    v::Int64=1,
    a::Int512=Int512(1)
)
    if i > length(primes)
        push!(factorizations, (v, a))
        return
    end
    p = primes[i]
    if a * p > b
        push!(factorizations, (v, a))
        return
    end
    k = counts[i]
    i_next = i + 1
    v_next = v
    a_next = a
    for _ in 0:k
        if a_next > b
            break
        end
        term = generate(
            b,
            m,
            primes,
            counts,
            factorizations;
            i=i_next,
            v=v_next,
            a=a_next
        )
        v_next = mod(v_next * (-p), m)
        a_next *= p
    end
end

function t(
    b::Int512,
    m::Int64,
    primes::Vector{Int64},
    counts::Vector{Int64}
)
    # Balanced split of primes
    primes_1::Vector{Int64} = []
    sizehint!(primes_1, length(primes))
    counts_1::Vector{Int64} = []
    sizehint!(counts_1, length(primes))
    primes_2::Vector{Int64} = []
    sizehint!(primes_2, length(primes))
    counts_2::Vector{Int64} = []
    sizehint!(counts_2, length(primes))

    num_factorizations_1 = 1
    num_factorizations_2 = 1
    for i in 1:length(primes)
        num_factorizations_i = counts[i] + 1
        if num_factorizations_1 <= num_factorizations_2
            num_factorizations_1 *= num_factorizations_i
            push!(primes_1, primes[i])
            push!(counts_1, counts[i])
        else
            num_factorizations_2 *= num_factorizations_i
            push!(primes_2, primes[i])
            push!(counts_2, counts[i])
        end
    end

    # Build each of the factorizations
    factorizations_1::Vector{Tuple{Int64, Int512}} = []
    sizehint!(factorizations_1, num_factorizations_1)
    generate(b, m, primes_1, counts_1, factorizations_1)
    sort!(factorizations_1, by=v->v[2])

    factorizations_2::Vector{Tuple{Int64, Int512}} = []
    sizehint!(factorizations_2, num_factorizations_2)
    generate(b, m, primes_2, counts_2, factorizations_2)
    sort!(factorizations_2, by=v->v[2])

    # Calculate partial sums
    acc_value = [0 for _ in 1:length(factorizations_2)]
    acc_value[1] = factorizations_2[1][1]
    for i in 2:length(factorizations_2)
        acc_value[i] = mod(acc_value[i - 1] + factorizations_2[i][1], m)
    end

    # Meet in the middle
    result = 0
    for (v_i, a_i) in factorizations_1
        # Find threshold using binary search
        start = 1
        finish = length(factorizations_2)
        while finish - start > 0
            middle = cld(start + finish, 2)
            a_j_start = factorizations_2[start][2]
            a_j_finish = factorizations_2[finish][2]
            if finish - start < 2 && a_i * a_j_start <= b && a_i * a_j_finish > b
                finish = start
                break
            end
            a_j_middle = factorizations_2[middle][2]
            if a_i * a_j_middle <= b
                start = middle
            else
                finish = middle
            end
        end
        term = mod(v_i * acc_value[finish], m)
        result = mod(result + term, m)
    end
    return result
end

function main()
    # Problem parameters
    n = 70
    l = Int512(10)^20
    h = Int512(10)^60
    m = 10^9 + 7

    # Algorithm parameters

    # Solution
    calc = PrimeSieve.Calculator(n)

    k = length(calc.primes)
    counts = zeros(Int64, k)

    # Calculate multiplicity of each prime
    # in the factorial of j!
    for r in 1:k
        p = calc.primes[r]
        p_acc = p
        while p_acc <= n
            counts[r] += fld(n, p_acc)
            p_acc *= p
        end
    end

    return mod(t(h, m, calc.primes, counts) - t(l - 1, m, calc.primes, counts), m)
end

@time println(main())
