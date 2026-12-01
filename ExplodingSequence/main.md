# Exploding Sequence

Define the sequence $a_1, a_2, a_3, \dots$ as:
- $a_1 = 1$
- $a_{n+1} = 6a_n^2 + 10a_n + 3$ for $n \ge 1$.

Examples:<br>
$a_3 = 2359$<br>
$a_6 = 269221280981320216750489044576319$<br>
$a_6 \bmod 1\,000\,000\,007 = 203064689$<br>
$a_{100} \bmod 1\,000\,000\,007 = 456482974$

Define $B(x,y,n)$ as $\sum (a_n \bmod p)$ for every prime $p$ such that $x \le p \le x+y$.

Examples:<br>
$B(10^9, 10^3, 10^3) = 23674718882$<br>
$B(10^9, 10^3, 10^{15}) = 20731563854$

Find $B(10^9, 10^7, 10^{15})$.

## Solution

Note that

$$
\begin{align*}
\iff& a_{n+1} = 6a_n^2 + 10a_n + 3 \\
\iff& 6a_{n+1} = 36a_n^2 + 60a_n + 18 \\
\iff& 6a_{n+1} + 5 = 36a_n^2 + 60a_n + 25 - 2 \\
\iff& 6a_{n+1} + 5 = (6a_n + 5)^2 - 2 \\
\end{align*}
$$

Let $b_n = 6a_n + 5$. Then the above equation reduces to $b_{n+1} = b_n^2 - 2$ with $b_1 = 11$. Now we will prove the following closed-form formula for $b_n$

$$
b_n = \omega^{2^{n-1}} + \bar{\omega}^{2^{n-1}} \\
\omega = \frac{11}{2} + \frac{3 \sqrt{13}}{2} \\
\bar{\omega} = \frac{11}{2} - \frac{3 \sqrt{13}}{2} \\
$$

Note that this is clearly true for $n = 1$. Assume it is true for $n$. Then

$$
\begin{align*}
b_{n+1}
&= b_n^2 - 2 \\
&= (\omega^{2^{n-1}} + \bar{\omega}^{2^{n-1}})^2 - 2 \\
&= \omega^{2^n} + \bar{\omega}^{2^n} + 2 (\omega^{2^{n-1}} \bar{\omega}^{2^{n-1}})  - 2 \\
&= \omega^{2^n} + \bar{\omega}^{2^n} + 2 (\omega \bar{\omega})^{2^{n-1}} - 2 \\
&= \omega^{2^n} + \bar{\omega}^{2^n} + 2 - 2 \\
&= \omega^{2^n} + \bar{\omega}^{2^n} \\
\end{align*}
$$

Note that we can express each term as

$$
\omega^{2^{n-1}} = \frac{1}{2^{2^{n-1}}} \cdot (A_n + B_n \sqrt{13})
$$

where $A_n, B_n \in \mathbb{Z}$. Suppose there is no $x^2 \equiv 13 \pmod {p}$. Then we can extend $\mathbb{F}_p$ to $\mathbb{F}_p[x] / (x^2 - 13)$. Note that such a field has order $p^2 - 1$. So we are left with how to evaluate $A_n + B_n \sqrt{13} = (11 + 3 \sqrt{13})^{2^{n-1}}$. Note that the exponent can be simplified modulo $p^2 - 1$. This still leaves a huge number but it can be evaluated quickly with binary exponentiation (also note that we don't care about $B_n$ since $\omega^{2^{n-1}} + \bar{\omega}^{2^{n-1}}$ should cancel out the terms associated with $\sqrt{13}$).

A similar argument can be applied to calculate $\bar{\omega}^{2^{n-1}}$, which produces $b_n$, which produces $a_n$.

Now, assuming there is an $x$ such that $x^2 \equiv 13 \pmod {p}$ we can just calculate everything in $\mathbb{F}_p$ instead. This means just changing the modulo for the exponents to $p - 1$. Everything else can stay the same.

Finally the primes in the range $[x, x+y]$ can be found by using a sieve to find primes up to $\sqrt{x+y}$ and then using these primes to sieve $[x, x+y]$.
