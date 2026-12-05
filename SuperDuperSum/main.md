# Super Duper Sum

The total number of prime factors of $n$, counted with multiplicity, is denoted $\Omega(n)$.<br>
For example, $\Omega(12)=3$, counting the factor $2$ twice, and the factor $3$ once.

Define $D(n, m)$ to be the sum of all divisors $d$ of $n$ where $\Omega(d)$ is divisible by $m$. <br>
For example, $D(24, 3)=1+8+12=21$.

The <b>superfactorial</b> of $n$, often written as $n\$$, is defined as the product of the first $n$ factorials:
$$n\$=1!\times 2! \times\cdots\times n!$$
The <b>superduperfactorial</b> of $n$, we write as $n\bigstar$, is defined as the product of the first $n$ superfactorials:
$$n\bigstar=1\$ \times 2\$ \times\cdots\times n\$ $$

You are given $D(6\bigstar, 6)=6368195719791280$.

Find $D(1\,000\bigstar, 1\,000)$. 
Give your answer modulo $999\,999\,001$.

## Solution

Factorize $n$ as $p_1^{s_1} \dots p_k^{s_k}$. Then $d \mid n$ can be factorized as $p_1^{t_1} \dots p_k^{t_k}$ and $\Omega(d) = t_1 + \dots + t_k$. So the problem reduces to finding all solutions to $t_1 + \dots + t_k = mw$ constrained by $0 \le t_i \le s_k$ and $0 \le w \le \lfloor (s_1 + \dots + s_k)/m \rfloor$.

Consider

$$
(1 + p_1 x + \dots + p_1^{s_1} x^{s_1}) \dots (1 + p_k x + \dots + p_k^{s_k} x^{s_k})
$$

From every element in the product pick one term. Multiplying them together gives us $d x^{\Omega(d)}$ where $d$ is a divisor of $n$. Compute this product modulo $x^m - 1$. Then the constant term gives us the sum of all elements $d$ that divide $n$ such that $m \mid \Omega(d)$.
