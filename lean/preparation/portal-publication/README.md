# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Lang’s conjectures on alternating fifth powers of Chebyshev polynomials

## Original statement

    Work in the fraction field of $\mathbb Z[x]$, with $x$ an indeterminate. For a positive integer $n$, use the signed Chebyshev endpoint and alternating fifth-power quotient below.
    
    $$
    \begin{aligned}
    z_n(x)&=(-1)^n S_{2n}(x), & p_n(x)&=\frac{1-z_n(x)}{x^2},\\
    R_n(x)&=\frac{(x^2-3)(x^4-5x^2+5)}{p_n(x)^2}
    \sum_{k=0}^n (-1)^k\left(\frac{S_{2k-1}(x)}{x}\right)^5 .
    \end{aligned}
    $$
    
    For every $n\ge 1$, is $p_n(x)\ne 0$, and do there exist $H,h\in\mathbb Z[y]$, both of degree exactly $3n$, such that $h(-1)=-14$ and the following identities hold under $y=x^2$?
    
    $$
    \begin{aligned}
    H(x^2)&=R_n(x),\\
    h(x^2)&=R_n(x)+3z_n(x)-8z_n(x)^2-4z_n(x)^3 .
    \end{aligned}
    $$

## Source or original work

    Wolfdieter Lang, OEIS entries A220671 and A220672, signed January 11 and 14, 2013, respectively. The defining comments and the companion entry’s formula field.

## Definitions and assumptions

    The Chebyshev polynomials of the second kind in this normalization satisfy $S_{-1}=0$, $S_0=1$, and $S_{j+1}(x)=xS_j(x)-S_{j-1}(x)$ for $j\ge 0$.
    
    The $k=0$ summand is zero. The coefficient arrays assign their row at $n=0$ separately.
