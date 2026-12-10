# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Peter Bala’s exponential formula conjecture for OEIS A119370

## Original statement

    Show that the normalized quadratic equation has a unique solution and that every such solution satisfies Peter Bala’s identity
    $$
    A(x)=1+x\exp\bigl(L(x)\bigr),\qquad
    L(x)=\sum_{n\ge1}\frac{x^n g_n(x)}{n},\qquad
    g_n(x)=\sum_{k=0}^{n}\binom{n}{k}^{2}(1+x)^k.
    $$
    The two sums use the same variable $x$. The series $L(x)$ receives contributions in degree $m$ only from terms with $1\le n\le m$. In particular $L(0)=0$, so $\exp(L)=\sum_{j\ge0}L^j/j!$ is a formal series whose degree-$m$ coefficient uses $0\le j\le m$. The term $j=0$ is $1$. The identity is an equality of all coefficients, including degree zero.
    
    For the square-root expression printed in the entry, show that there is a unique $S(x)\in\mathbb{Q}[[x]]$ with $S(0)=1$ and
    $$
    S(x)^2=(1+x^2)^2-4x(1+x).
    $$
    Show that $(1+x^2)-S(x)$ is divisible by $x$ and that $A(x)=\frac{(1+x^2)-S(x)}{2x(1+x)}$. Here division first removes the factor $x$ by shifting coefficients and then divides by the unit $2(1+x)$.

## Source or original work

    Peter Bala’s conjecture in OEIS A119370, The On-Line Encyclopedia of Integer Sequences. OEIS A119370, rev. 37. FORMULA, sixth entry, “Conjecture: A(x) = 1 + x*exp(…)”, signed Peter Bala, 10 September 2024. The quadratic is in NAME, the square-root expression is the first FORMULA entry, and EXAMPLE gives the normalization.

## Definitions and assumptions

    Work in $\mathbb{Q}[[x]]$. Let $A(x)$ denote the ordinary generating function of OEIS A119370, specified by $[x^0]A(x)=1$ and the equation
    $$
    A(x)=1+xA(x)^2+x^2\bigl(A(x)^2-A(x)\bigr).
    $$
