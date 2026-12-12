# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Weinstein’s conjecture on the primitivity of three-term Fibonacci sums

## Original statement

    Prove or disprove that $f_i+f_{i+3}+f_{i+5}$ is $F$-primitive for every integer $i\ge 1$.

## Source or original work

    F. V. Weinstein, Notes on Fibonacci Partitions, thirteenth arXiv revision, 12 May 2018. Section Eight, final sentence of Remark Eight dot Two.

## Definitions and assumptions

    Let $f_0=f_1=1$ and $f_{j+2}=f_{j+1}+f_j$ for every integer $j\ge 0$. For each nonnegative integer $n$, let $F(n)$ count the finite sets $S$ of positive indices with $\sum_{j\in S} f_j=n$. The Zeckendorf partition of a positive integer $n$ is the unique such set in which successive indices in increasing order differ by at least two.
    
    For an integer $k>1$, let $m_F(k)$ be the least positive integer $n$ with $F(n)=k$. The number $k$ is $F$-primitive if all indices in the Zeckendorf partition of $m_F(k)$ have the same parity.
