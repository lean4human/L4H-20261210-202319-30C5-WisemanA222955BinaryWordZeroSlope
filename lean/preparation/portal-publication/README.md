# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Wiseman’s conjecture on zero-slope least-squares fits of binary words

## Original statement

    Let $b=(b_1,\ldots,b_n)$ be a nonempty binary word and let $b^{\mathrm{rev}}=(b_n,\ldots,b_1)$ be its reversal. The total squared error of the affine line $y=\alpha+\beta x$ fitted to the points $(i,b_i)$ is
    $$
    E_b(\alpha,\beta)=\sum_{i=1}^{n}(b_i-\alpha-\beta i)^2.
    $$
    
    Prove Wiseman’s conjecture that the following three conditions are equivalent.
    
    - Some horizontal line minimizes $E_b(\alpha,\beta)$ over all real intercepts and slopes.
    - The sums of the positions with value $1$ agree in the two words, so $S(b)=S(b^{\mathrm{rev}})$, where $S(b)=\sum_{i=1}^{n}i b_i$.
    - The sums of the prefix sums agree in the two words, so $T(b)=T(b^{\mathrm{rev}})$, where $T(b)=\sum_{j=1}^{n}\sum_{i=1}^{j}b_i$.

## Source or original work

    Gus Wiseman’s January 7, 2023 conjecture in the COMMENTS of OEIS A222955, an entry by R. H. Hardin dated March 10, 2013.

## Definitions and assumptions

    The length satisfies $n\ge 1$, positions run from $1$ to $n$, and each $b_i$ belongs to $\{0,1\}$. By the convention in A222955, a single point admits a horizontal best fit. When the word is viewed as a column, every row is a singleton, so membership in A222955 is determined by the fit to the column.
    
    In Lean, the fit is over rational intercepts and slopes. A minimizing horizontal line must have the mean of the binary values as its intercept, which is rational. Continuity of the squared error and density of the rationals extend optimality of this line to all real intercepts and slopes. Reversal sends position $i$ to $n+1-i$, so the position-sum equality is expressed in Lean as $2S(b)=(n+1)\sum_{i=1}^{n} b_i$. Interchanging the two finite sums gives $T(b)=\sum_{i=1}^{n}(n+1-i)b_i=S(b^{\mathrm{rev}})$.
