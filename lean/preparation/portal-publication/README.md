# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Archer–Laudone Conjecture 5.10 on Fixed Avoider Counts under the Fundamental Bijection

## Original statement

    Let $S_n$ be the set of permutations of $\{1,\ldots,n\}$. Define the fundamental bijection $\theta:S_n\to S_n$ by writing each cycle of $\pi$ starting at its largest element, ordering the cycles by increasing largest element, and erasing the parentheses to obtain the one-line word for $\theta(\pi)$.
    
    For $\sigma\in S_3$, a permutation $\pi$ avoids $\sigma$ if it has no subsequence $\pi(a),\pi(b),\pi(c)$ with $a<b<c$ whose relative order is the same as that of $\sigma(1),\sigma(2),\sigma(3)$. Write $f_n^k(\sigma)$ for the number of permutations $\pi\in S_n$ that avoid $\sigma$ and satisfy $\theta^k(\pi)=\pi$, where $\theta^k$ is the $k$-fold iterate under composition.
    
    Archer and Laudone conjectured that for every $i\ge 1$, every $n\ge 1$, and every $\sigma\in S_3$,
    $$
    f_n^i(\sigma)=f_n^1(\sigma)
    \quad\Longleftrightarrow\quad
    f_n^{3i}(\sigma)=f_n^3(\sigma).
    $$

## Source or original work

    Kassie Archer and Robert P. Laudone pose the biconditional in Conjecture 5.10, §5, p. 19 of arXiv:2407.06338v1 (8 July 2024). The fixed-avoider count is defined on p. 15. Pattern avoidance and the fundamental bijection are defined in §2, p. 2.

## Definitions and assumptions

    The parameters $i$ and $n$ are positive integers. The pattern $\sigma$ ranges over all six permutations in $S_3$.
