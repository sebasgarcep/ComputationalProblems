# Bounded Divisors


Let $n$ be a natural number and  $p_1^{\alpha_1}\cdot p_2^{\alpha_2}\cdots p_k^{\alpha_k}$ its prime factorisation.<br>
Define the <b>Liouville function</b> $\lambda(n)$ as $\lambda(n) = (-1)^{\sum\limits_{i=1}^{k}\alpha_i}$.<br>
(i.e. $-1$ if the sum of the exponents $\alpha_i$ is odd and $1$ if the sum of the exponents is even. )<br>
Let $S(n,L,H)$  be the sum $\lambda(d) \cdot d$ over all divisors $d$ of $n$ for which $L \leq d \leq H$.


You are given:

- $S(10! , 100, 1000) = 1457$
- $S(15!,  10^3, 10^5) = -107974$
- $S(30!,10^8, 10^{12}) = 9766732243224$.

Find $S(70!,10^{20}, 10^{60})$ and give your answer modulo $1\,000\,000\,007$.

## Solution

Note that

$$
S(n, L, H) = \sum_{\substack{d \mid n \\ L \le d \le H}} \lambda(d) \cdot d
$$

Let

$$
T(n, B) = \sum_{\substack{d \mid n \\ d \le B}} \lambda(d) \cdot d
$$

Then $S(n, L, H) = T(n, H) - T(n, L - 1)$, so calculating $T(n, B)$ efficiently is enough.

To solve $T(n, B)$ we factorize $n!$ using Legendre's formula, then split the primes into two buckets (as evenly as possible). We generate all factorizations from these buckets and order them based on their magnitude. Then given a factorization $d_1$ from the first bucket we can find all factorizations $d_2$ in the second bucket such that $d := d_1 d_2 \le B$ (i.e. meet in the middle).

We can keep a partial sum of the $\lambda(d_2) \cdot d_2$ values of the second bucket and use binary search to find the threshold where $d_1 d_2$ goes from being less than or equal to $B$ to being larger than $B$. Since $\lambda(d_1) \cdot d_1 \cdot \lambda(d_2) \cdot d_2 = \lambda(d) \cdot d$ this enough to calculate the part of the final sum that corresponds to $d_1$.
