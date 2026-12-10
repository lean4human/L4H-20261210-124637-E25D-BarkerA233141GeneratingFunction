# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Barker’s generating-function conjecture for OEIS A233141

## Original statement

    For each integer $n\ge 1$, let $a_n$ count the $n\times2$ arrays with entries in $\{0,1,2,3,4,5\}$ and with $0$ in the top left cell. Use row indices $0,\ldots,n-1$ and column indices $0,1$. Require the following.
    
    - The two entries in a row may not sum to $5$. For $0\le i<n-1$, the same restriction applies to the vertical pairs $(i,0),(i+1,0)$ and $(i,1),(i+1,1)$ and to the antidiagonal pair $(i,1),(i+1,0)$.
    - In row-major order, with rank $2i+j$ at $(i,j)$, every occurrence of $2$, $3$, or $4$ has a strictly earlier $1$, and every occurrence of $3$ also has a strictly earlier $2$. A label can be absent.
    
    Is Barker's proposed identity valid in $\mathbb{Q}[[x]]$?
    
    $$
    \sum_{n\ge 1} a_n x^n
    = \frac{x(2-34x+93x^2-22x^3+x^4)}{(1-x)(1-18x+x^2)(1-6x+x^2)}.
    $$

## Source or original work

    OEIS A233141, revision 8. R. H. Hardin’s sequence entry (4 December 2013), with Colin Barker’s “Empirical g.f.” contribution (8 October 2018).

## Definitions and assumptions

    The OEIS count starts at height $1$. Set $a_0=0$, since a height-zero array has no top left cell. The denominator has coefficient $1$ in degree zero, so the quotient uses formal power series inversion.
