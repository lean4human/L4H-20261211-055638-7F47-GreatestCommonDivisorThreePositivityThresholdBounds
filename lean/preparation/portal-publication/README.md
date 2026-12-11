# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bounds on the positivity threshold when the greatest common divisor is three

## Original statement

    For every choice of the parameters above, the set
    
    $$
    \bigl\{\lambda\in\mathbb R:\lambda\ge 0,\ \tau_{n,k}-\lambda H_v\text{ is positive}\bigr\}
    $$
    
    has a greatest element $\lambda_v^{\max}$, which satisfies
    
    $$
    n-k\ \le\ \lambda_v^{\max}\ \le\ n-k+\frac{n-3}{\,n-\frac{2}{3}k\,}.
    $$

## Source or original work

    Anindita Bera, Gniewomir Sarbicki and Dariusz Chruściński, preprint on optimizing positive maps in matrix algebras, 18 September 2023. Page three, the interval assertion in Conjecture Two immediately before Equation Twelve. Page seven, Section Three, the interval assertion in Conjecture Three immediately before Equation Thirty-Five.

## Definitions and assumptions

    Let $n$ and $k$ be positive integers with $1\le k<n$ and $\gcd(n,k)=3$. Let $M_n(\mathbb C)$ be the algebra of complex matrices of order $n$. Let $\varepsilon$ be projection onto the diagonal and let $S$ be the cyclic shift given by $S e_j=e_{(j+1)\bmod n}$ on the standard basis indexed from zero. For $X\in M_n(\mathbb C)$, define
    
    $$
    \tau_{n,k}(X)=(n-k)\varepsilon(X)+\sum_{i=1}^k\varepsilon\!\left(S^iX(S^i)^*\right)-X.
    $$
    
    For $r\in\{1,2\}$ and $0\le j<n$, set $(v_r)_j=\exp(2\pi\mathrm{i}rj/3)/\sqrt n$. Take any $\alpha,\beta\in\mathbb C$ with $|\alpha|^2+|\beta|^2=1$, and set $v=\alpha v_1+\beta v_2$. Define $H_v(X)=(vv^*)\circ X$, where $^*$ denotes conjugate transpose and $\circ$ denotes the entrywise product. A map is positive if it sends every positive semidefinite matrix to a positive semidefinite matrix.
