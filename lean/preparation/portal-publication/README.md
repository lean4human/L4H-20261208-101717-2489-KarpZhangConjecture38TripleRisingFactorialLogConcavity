# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Karp–Zhang Conjecture 3.8 on coefficientwise log-concavity of the triple rising-factorial series

## Original statement

    For a sequence satisfying the assumptions, let $(t)_j=t(t+1)\cdots(t+j-1)$ be the rising factorial, with $(t)_0=1$. Form the formal power series
    $$
    F(t;x)=\sum_{n=1}^{\infty}f_n\frac{(t)_{3n}}{(3n-1)!}x^n.
    $$
    
    Is $t\mapsto F(t;x)$ coefficientwise log-concave on $[0,\infty)$? More explicitly, for all real $\mu,\alpha,\beta\geq 0$ and every integer $m\geq 0$, is
    $$
    [x^m]\bigl(F(\mu+\alpha;x)F(\mu+\beta;x)
          -F(\mu;x)F(\mu+\alpha+\beta;x)\bigr)\geq 0?
    $$
    
    The coefficient is obtained by finite Cauchy products of formal series.

## Source or original work

    Dmitrii Karp and Yi Zhang (2023), Log-concavity and log-convexity of series containing multiple Pochhammer symbols, arXiv:2305.09029v3 (9 December 2023). arXiv:2305.09029v3, §3, Conjecture 3.8 (printed p. 8). See §1, equation (2) and the coefficientwise convention (p. 1), and Definition 1.1 (p. 2). Journal version: Fractional Calculus and Applied Analysis 27 (2024), 458–486, DOI 10.1007/s13540-023-00238-0.

## Definitions and assumptions

    Let $(f_n)_{n\geq 0}$ be a fixed nonnegative real sequence with at least one nonzero term. It satisfies $f_k^2\geq f_{k-1}f_{k+1}$ for every integer $k\geq 1$, and its positive support is an interval of integers. Equivalently, for each $N\geq 0$ with $f_N=0$, either $f_{N+i}=0$ for all $i\geq 0$ or $f_{N-i}=0$ for all integers $0\leq i\leq N$. Leading zeros and zeros beyond the end of a finite support are allowed. The same sequence is used at all parameter values.
