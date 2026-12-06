module Common

"""
Computes the b-th root of a
"""

function bit_length(n::T)::Int64 where {T<:Integer}
    value = 0
    while n > zero(n)
        value += 1
        n >>= 1
    end
    return value
end

function icbrt(n::T)::T where {T<:Integer}
    if n < zero(n)
        return icbrt(-n)
    end
    if n == zero(n)
        return zero(n)
    end
    l = bit_length(n)
    start = T(1) << fld(l - 1, 3)
    finish = T(1) << cld(l, 3)
    while finish - start > 0
        middle = cld(start + finish, 2)
        if middle == finish
            finish = start
            break
        end
        test = middle^3
        if test <= n
            start = middle
        else
            finish = middle
        end
    end
    return finish
end

function iroot(a, b)
    if b == 1
        return a
    end

    if b == 2
        return isqrt(a)
    end

    test_value = Int64(floor(Float64(a)^(1.0 / b)))
    if (test_value + 1)^b <= a
        return test_value + 1
    end
    
    return test_value
end

"""
Computes sum(n=1, x) n
"""
function summation_formula(modulo::Int64, x::Int64)::Int64
    value = 1
    if x & 1 == 0
        value = mod(x >> 1, modulo);
        value *= mod(x + 1, modulo)
    else
        value = mod(x, modulo);
        value *= mod((x + 1) >> 1, modulo)
    end
    value = mod(value, modulo)
    return value
end

"""
Computes n! mod m
"""
function factorial_mod(n::Int64, m::Int64)
    v = 1
    for i in 1:n
        v = mod(v * i, m)
    end
    return v
end

end