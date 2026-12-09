# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sobolewski–Ulas Conjecture 5.7 on Hankel determinant zeros at doubled roots of unity

## Original statement

    For every integer $d\ge 2$, every primitive $d$th root of unity $\zeta\in\mathbb C$, and every integer $n\ge 2$, the conjecture asserts that
    $$
    H(n,2\zeta)=0\quad\Longleftrightarrow\quad n\in A_d.
    $$

## Source or original work

    Bartosz Sobolewski and Maciej Ulas, Hankel determinants of weighted binary sums of digits, arXiv:2607.09376v1 (10 July 2026). Section 5.1, Conjecture 5.7, p. 31. Theorem 5.4 on pp. 28–29 defines the radii, and the paragraph immediately after its proof on p. 29 defines the set of indices. Section 1.1, p. 3 defines the weighted digit sum and determinant.

## Definitions and assumptions

    For $u\ge 0$, write $u=\sum_{j\ge 0}\varepsilon_j2^j$ in binary with $\varepsilon_j\in\{0,1\}$. For $t\in\mathbb C$, put
    $$
    S(u,t)=\sum_{j\ge 0}\varepsilon_jt^j,\qquad
    H(n,t)=\det\bigl[S(i+j,t)\bigr]_{0\le i,j<n}.
    $$
    
    For each integer $\ell\ge d+1$, write $\ell=qd+r$ with integers $q\ge 1$ and $1\le r\le d$, and set
    $$
    z_{d,\ell}=
    2^r\frac{2^{qd}-1}{2^d-1}
    -\begin{cases}2,&r<d,\\1,&r=d.\end{cases}
    $$
    
    The union ranges over positive odd integers $s$ and uses intervals that are open on the left and closed on the right.
    $$
    A_d=\mathbb Z_{>0}\cap
    \bigcup_{\ell\ge d+1}\ \bigcup_{\substack{s\ge 1\\s\ \mathrm{odd}}}
    \left(2^\ell s-z_{d,\ell}-1,\ 2^\ell s+z_{d,\ell}+1\right].
    $$
    
    Primitivity means that $\zeta$ has multiplicative order exactly $d$.
