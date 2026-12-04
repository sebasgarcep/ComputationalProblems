# Fractional Sequences

For any positive integer $k$, a finite sequence $a_i$ of fractions $x_i/y_i$ is defined by:<br>
$a_1 = 1/k$ and<br>
$a_i = (x_{i - 1} + 1) / (y_{i - 1} - 1)$ reduced to lowest terms for $i \gt 1$.<br>
When $a_i$ reaches some integer $n$, the sequence stops. (That is, when $y_i = 1$.)<br>
Define $f(k) = n$. <br>
For example, for $k = 20$:

$1/20 \to 2/19 \to 3/18 = 1/6 \to 2/5 \to 3/4 \to 4/3 \to 5/2 \to 6/1 = 6$

So $f(20) = 6$.

Also $f(1) = 1$, $f(2) = 2$, $f(3) = 1$ and $\sum f(k^3) = 118937$ for $1 \le k \le 100$.

Find $\sum f(k^3)$ for $1 \le k \le 2 \times 10^6$.

## Solution

Let $w(k) = f(k - 1)$ for simplicity of the following calculations.

Suppose $k$ is prime and that there is a natural number $r$ such that $1 \le r < k - 1$ and there exists $g = \gcd(1 + r, k - 1 - r) > 1$. This implies $g | k$, but since $g > 1$ and $k$ is prime we have $g = k$. But then $k \mid k - 1 - r$, which is a contradiction. Thus $w(k) = k - 1$.

Suppose $k = p^e$ where $p$ is prime and $e > 1$. By the above argument $g \mid k$. Thus $g$ is a power of $p$ and $r + 1$ is a multiple of a power of $p$. Let $r = p - 1$ (which is the minimal $r$ that satisfies the previous statement). Then $g = \gcd(p, k - 1 - p + 1) = \gcd(p, p^e - p) = p$. The leftover fraction after dividing numerator and denominator by $g = p$ is $1/(p^{e-1} - 1)$ and therefore $w(p^e) = w(p^{e-1}) = \dots = w(p) = p - 1$.

Suppose $k = p_1^{e_1} \dots p_s^{e_s}$ with $p_1 < \dots < p_s$ and $s > 1$. By the above arguments $g = \gcd(1 + r, p_1^{e_1} \dots p_s^{e_s} - 1 - r) > 1$ when $r = p_1 - 1$ and such $r$ is minimal. Since the fraction after dividing by $g$ becomes $1/p_1^{e_1} \dots p_s^{e_s}$ then $w(k) = w(k/p_1)$. Since we are always reducing the term by the smallest prime until we just have one prime left $w(k) = w(p_s^{e_s}) = p_s - 1$ where $p_s$ is the largest prime that divides $k$.

Note that

$$
\begin{align*}
\sum f(k^3)
&= \sum w(k^3 + 1) \\
&= \sum w((k+1) \cdot (k^2-k+1)) \\
\end{align*}
$$

So we only need to know the primes up to $2 \times 10^6 + 1$ to factor either of these terms.

The first term can be factored quickly using a prime sieve. The second term requires us to solve $k^2-k+1 \equiv 0 \pmod{p} \iff k^2 + 2 \cdot \frac{p-1}{2} \cdot k + (\frac{p-1}{2})^2 \equiv (\frac{p-1}{2})^2 - 1 \pmod{p} \iff [k + \frac{p-1}{2}]^2 \equiv (\frac{p-1}{2})^2 - 1 \pmod{p}$ which we can solve using Tonelli-Shanks. This gives us at most two possible $k \pmod{p}$ we can use to sieve over the second term.
