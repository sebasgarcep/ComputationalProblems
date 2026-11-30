# Sequence of Points on a Hyperbola

Let $H$ be the hyperbola defined by the equation $12x^2 + 7xy - 12y^2 = 625$.

Next, define $X$ as the point $(7, 1)$. It can be seen that $X$ is in $H$.

Now we define a sequence of points in $H$, $\{P_i: i \geq 1\}$, as:
- $P_1 = (13, 61/4)$.
- $P_2 = (-43/6, -4)$.
- For $i \gt 2$, $P_i$ is the unique point in $H$ that is different from $P_{i-1}$ and such that line $P_iP_{i-1}$ is parallel to line $P_{i-2}X$. It can be shown that $P_i$ is well-defined, and that its coordinates are always rational.

<div class="center"><img src="https://projecteuler.net/resources/images/0422_hyperbola.gif?1678992057" class="dark_img" alt="0422_hyperbola.gif"></div>

You are given that $P_3 = (-19/2, -229/24)$, $P_4 = (1267/144, -37/12)$ and $P_7 = (17194218091/143327232, 274748766781/1719926784)$.

Find $P_n$ for $n = 11^{14}$ in the following format:<br>If $P_n = (a/b, c/d)$ where the fractions are in lowest terms and the denominators are positive, then the answer is $(a + b + c + d) \bmod 1\,000\,000\,007$.

For $n = 7$, the answer would have been: $806236837$.

## Solution

Let $P, Q$ be points in the hyperbola and let the above operation be $P \star Q$.

Note that the above formula can be factored as $\frac{4x - 3y}{25} \cdot \frac{3x + 4y}{25} = 1$. Let $a = \frac{4x - 3y}{25}, b = \frac{3x + 4y}{25}$. Thus $ab = 1$ and $\begin{pmatrix} a \\ b \end{pmatrix} = \begin{pmatrix} 4/25 & -3/25 \\ 3/25 & 4/25 \end{pmatrix} \begin{pmatrix} x \\ y \end{pmatrix}$. Note that the determinant of this matrix is positive, so there is a bijection $f$ between $(a, b)$ and $(x, y)$ and this bijection is an affine map, which implies $f(P \star Q) = f(P) \star f(Q)$. Thus we can study the problem in the simpler space $ab = 1$ and then use $f^{-1}$ to map back to the original space.

Note that $X = (1, 1), P_1 = (1/4, 4), P_2 = (-2/3, -3/2)$ in the mapped space. Let $P \cdot Q$ be the point on the hyperbola obtained from intersecting the hyperbola with a line parallel to $PQ$ going through $X$. Clearly $P \cdot Q = Q \cdot P$, so this operation is commutative. Note that $P \cdot X = X \cdot P = P$. We can also define an inverse by taking the slope of the tangent at $X$ and constructing a line going through P. The other intersection point then has to be the inverse of $P$ (named $P^{-1}$) with respect to the operation.

We've almost proven that this new operation forms a group. We just need to prove associativity now. Let $(\cdot)_x$ and $(\cdot)_y$ be the first and second entry, respectively, of a two-dimensional vector. Suppose $P, Q$ are points in the hyperbola $ab = 1$ and let $R = P \cdot Q$. Then equating the slopes of $PQ$ and $RX$ we get

$$
\frac{P_y - Q_y}{P_x - Q_x} = \frac{R_y - X_y}{R_x - X_x}
$$

Note that this suffers from singularities when $P = Q$ or $R = X$, but the equation still holds in the limit (i.e. the tangent line). Now $P_y = 1/P_x, Q_y = 1/Q_x, R_y = 1/R_x$. Thus

$$
\begin{align*}
\frac{1/P_x - 1/Q_x}{P_x - Q_x} &= \frac{1/R_x - 1}{R_x - 1} \\
\iff \frac{Q_x - P_x}{P_x Q_x (P_x - Q_x)} &= \frac{1 - R_x}{R_x (R_x - 1)} \\
\iff -\frac{1}{P_x Q_x} &= -\frac{1}{R_x} \\
\iff R_x = P_x Q_x \\
\end{align*}
$$

Thus the $\cdot$ operation behaves like multiplication in the reals. Since multiplication is associative, so is $\cdot$, implying that $\cdot$ induces an abelian group on points in the hyperbola. Furthermore this group is isomorphic to the group induced by multiplication on $\mathbb{R} \setminus \{0\}$.

Now let's show that $R := P \star Q = P \cdot Q^{-1} \iff R \cdot Q = P$. By definition $R$ is the point obtained from the line passing through $Q$ and parallel to $PX$. Such line is therefore $RQ$. Its parallel line is $PX$ by construction. Thus $R \cdot Q = P$, which is the result we wanted to prove.

From now on we will operate in the multiplicative group on the reals (or the rationals, since it's what we care about to solve this problem). The above theory supports the following fact

$$
(P_i)_x = (P_{i-2})_x \cdot (P_{i-1})_x^{-1}
$$

Since every element in the sequence is of the form $(P_2)_x^{e_i} (P_1)_x^{g_i}$ then the exponents follow the linear recurrence

$$
e_i = e_{i-2} - e_{i-1} \\
e_1 = 0, e_2 = 1 \\
g_i = g_{i-2} - g_{i-1} \\
g_1 = 1, g_2 = 0
$$

Or in matrix form

$$
\begin{align*}

\iff &
\begin{pmatrix}
e_i & g_i \\
e_{i-1} & g_{i-1} \\
\end{pmatrix}
=
\begin{pmatrix}
-1 & 1 \\
1 & 0 \\
\end{pmatrix}
\begin{pmatrix}
e_{i-1} & g_{i-1} \\
e_{i-2} & g_{i-2} \\
\end{pmatrix} \\

\iff &
\begin{pmatrix}
e_{n+1} & g_{n+1} \\
e_n & g_n \\
\end{pmatrix}
=
\begin{pmatrix}
-1 & 1 \\
1 & 0 \\
\end{pmatrix}^{n-1}
\begin{pmatrix}
1 & 0 \\
0 & 1 \\
\end{pmatrix} \\

\end{align*}
$$

Let $M = \begin{pmatrix} -1 & 1 \\ 1 & 0 \end{pmatrix}$. Then

$$
(P_n)_x
=
(P_2)_x^{M_{2,1}^{n-1}} \cdot (P_1)_x^{M_{2,2}^{n-1}} \\
$$

and

$$
(P_n)_y
=
(P_2)_y^{M_{2,1}^{n-1}} \cdot (P_1)_y^{M_{2,2}^{n-1}}
$$

Given that

$$
\begin{pmatrix} 4/25 & -3/25 \\ 3/25 & 4/25 \end{pmatrix}^{-1} = \begin{pmatrix} 4 & 3 \\ -3 & 4 \end{pmatrix}
$$

The problem's solution is found using the formula

$$
\begin{align*}
&= \begin{pmatrix} 4 & 3 \\ -3 & 4 \end{pmatrix} \begin{pmatrix} (P_2)_x^{M_{2,1}^{n-1}} \cdot (P_1)_x^{M_{2,2}^{n-1}} \\ (P_2)_y^{M_{2,1}^{n-1}} \cdot (P_1)_y^{M_{2,2}^{n-1}} \end{pmatrix} \\

&= \begin{pmatrix} 4 & 3 \\ -3 & 4 \end{pmatrix} \begin{pmatrix} (-2/3)^{M_{2,1}^{n-1}} \cdot (1/4)^{M_{2,2}^{n-1}} \\ (-3/2)^{M_{2,1}^{n-1}} \cdot 4^{M_{2,2}^{n-1}} \end{pmatrix} \\

&= \begin{pmatrix} 4 \cdot (-2/3)^{M_{2,1}^{n-1}} \cdot (1/4)^{M_{2,2}^{n-1}} + 3 \cdot (-3/2)^{M_{2,1}^{n-1}} \cdot 4^{M_{2,2}^{n-1}} \\ -3 \cdot (-2/3)^{M_{2,1}^{n-1}} \cdot (1/4)^{M_{2,2}^{n-1}} + 4 \cdot (-3/2)^{M_{2,1}^{n-1}} \cdot 4^{M_{2,2}^{n-1}} \end{pmatrix} \\

\end{align*}
$$

Since $M$ is the inverse of the Fibonacci sequence matrix we get $M^k = \begin{pmatrix} F_{-(k+1)} & F_{-k} \\ F_{-k} & F_{-(k-1)} \end{pmatrix}$ with $F_{-k} = (-1)^{k+1} F_k$ (this can be easily proven by induction). Thus $M_{2,1}^{n-1} = (-1)^n F_{n-1}$ and $M_{2,2}^{n-1} = (-1)^{n-1} F_{n-2}$.

Thus if $n$ is even then $M_{2,1}^{n-1}$ is positive and $M_{2,2}^{n-1}$ is negative. Which gives the following expression for the above vector

$$
\begin{align*}

&= \begin{pmatrix}
(-1)^{F_{n-1}} \dfrac{2^{2 + F_{n-1} + 2F_{n-2}} \, 3^{0}}{2^{0} \, 3^{F_{n-1}}}
+ (-1)^{F_{n-1}} \dfrac{2^{0} \, 3^{1 + F_{n-1}}}{2^{F_{n-1} + 2F_{n-2}} \, 3^{0}} \\[2ex]
(-1)^{1 + F_{n-1}} \dfrac{2^{F_{n-1} + 2F_{n-2}} \, 3^{1}}{2^{0} \, 3^{F_{n-1}}}
+ (-1)^{F_{n-1}} \dfrac{2^{2} \, 3^{F_{n-1}}}{2^{F_{n-1} + 2F_{n-2}} \, 3^{0}}
\end{pmatrix} \\

&= \begin{pmatrix}
\dfrac{(-1)^{F_{n-1}} \, 2^{2 + 2F_{n-1} + 4F_{n-2}}
+ (-1)^{F_{n-1}} \, 3^{1 + 2F_{n-1}}}
{2^{F_{n-1} + 2F_{n-2}} \cdot 3^{F_{n-1}}} \\[3ex]
\dfrac{(-1)^{1 + F_{n-1}} \, 2^{2F_{n-1} + 4F_{n-2} - 2}
+ (-1)^{F_{n-1}} \, 3^{2F_{n-1} - 1}}
{2^{F_{n-1} + 2F_{n-2} - 2} \cdot 3^{F_{n-1} - 1}}
\end{pmatrix} \\

\end{align*}
$$

which hold if $n$ is large enough (to avoid some of the exponents being negative). Note that only $2, 3$ divide the denominator, but only one term in the numerator is divisible by each of them. Thus the numerator is not divisible by either of these two primes. Thus, these fractions are in lowest terms.

Conversely if $n$ is odd then $M_{2,1}^{n-1}$ is negative and $M_{2,2}^{n-1}$ is positive. Thus the expression becomes

$$
\begin{align*}

&= \begin{pmatrix}
(-1)^{F_{n-1}} \dfrac{2^{2} \, 3^{F_{n-1}}}{2^{F_{n-1} + 2F_{n-2}} \, 3^{0}}
+ (-1)^{F_{n-1}} \dfrac{2^{F_{n-1} + 2F_{n-2}} \, 3^{1}}{2^{0} \, 3^{F_{n-1}}} \\[2ex]
(-1)^{1 + F_{n-1}} \dfrac{2^{0} \, 3^{1 + F_{n-1}}}{2^{F_{n-1} + 2F_{n-2}} \, 3^{0}}
+ (-1)^{F_{n-1}} \dfrac{2^{2 + F_{n-1} + 2F_{n-2}} \, 3^{0}}{2^{0} \, 3^{F_{n-1}}}
\end{pmatrix} \\

&= \begin{pmatrix}
\dfrac{(-1)^{F_{n-1}} \, 3^{2F_{n-1} - 1}
+ (-1)^{F_{n-1}} \, 2^{2F_{n-1} + 4F_{n-2} - 2}}
{2^{F_{n-1} + 2F_{n-2} - 2} \cdot 3^{F_{n-1} - 1}} \\[3ex]
\dfrac{(-1)^{1 + F_{n-1}} \, 3^{1 + 2F_{n-1}}
+ (-1)^{F_{n-1}} \, 2^{2 + 2F_{n-1} + 4F_{n-2}}}
{2^{F_{n-1} + 2F_{n-2}} \cdot 3^{F_{n-1}}}
\end{pmatrix}

\end{align*}
$$

which holds for $n$ large enough and a similar argument justifies this expression being in simplest terms.

Since the modulo is prime the exponents can be calculated modulo $p-1$ and each numerator/denominator is calculated independently modulo $p$.

## Sources

- https://www.researchgate.net/publication/305987450_Groups_associated_with_conics
