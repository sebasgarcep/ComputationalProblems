# Silver Tuples

A <dfn>Silver tuple</dfn> is an ordered tuple of integers $(a_1, a_2, \dots, a_k)$ such that $1\le a_1 \le a_2 \le  \dots \le a_k$ and

$$
a_1 \times a_2 \times \dots \times a_k = 25 \times (a_1 + a_2 + \dots + a_k)
$$

For example $(26,650)$ is a Silver tuple because $26 \times 650 = 25\times (26 + 650)$.

Let $S(k)$ be the number of distinct Silver tuples for a given value of $k$.

$S(2) = 3$ because there are exactly three Silver tuples for $k = 2$: $(26, 650)$, $(30, 150)$ and $(50, 50)$.

Find $\sum\limits_{k = 2}^{25} S(n)$.

## Solution

Note that

$$
a_1 \times a_2 \times \dots \times a_{k-1} = 25 \times \frac{a_1 + a_2 + \dots + a_k}{a_k} \le 25k
$$

which gives us a good bound to find candidates for $(a_1, a_2, \dots, a_{k-1})$. Suppose we have such a candidate. Let $s = a_1 \times a_2 \times \dots \times a_{k-1}, t = a_1 + a_2 + \dots + a_{k-1}$. Then $s \cdot a_k = 25t + 25 a_k \Rightarrow a_k = \frac{25t}{s - 25}$, which implies the sufficient and necessary conditions $s \gt 25$, $s - 25 \mid 25t$ and $\frac{25t}{s - 25} \ge a_{k-1}$.
