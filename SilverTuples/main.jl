include("../includes.jl")

using Printf

function search(
    k::Int64;
    s::Int64=1,
    t::Int64=0,
    i::Int64=1,
    a::Int64=1
)
    if i == k
        return s > 25 && mod(25 * t, s - 25) == 0 && fld(25 * t, s - 25) >= a ? 1 : 0
    end
    result = 0
    i_next = i + 1
    a_next = a
    while s * a_next^(k - i) <= 25 * k
        s_next = s * a_next
        t_next = t + a_next
        result += search(
            k;
            s=s_next,
            t=t_next,
            i=i_next,
            a=a_next
        )
        a_next += 1
    end
    return result
end

function main()
    # Problem parameters

    # Algorithm parameters

    # Solution
    result = 0
    for k in 2:25
        result += search(k)
    end

    return result
end

@time println(main())
