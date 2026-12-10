# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bhunia–Damase–Khare Question 7.4 on equality of numerical radii for Schur powers

## Original statement

    Let $n\ge 2$ be an integer and let $A\in M_n(\mathbb{C})$. Write $\|A\|_{2\to2}$ for its Euclidean operator norm, $w(A)=\max_{\|x\|_2=1}|x^*Ax|$ for its numerical radius, and $(A^{\circ m})_{ij}=(A_{ij})^m$ for its $m$th Schur power.
    
    Prove that the two conditions
    $$
    w(A)=\|A\|_{2\to2},\qquad
    w(A^{\circ m})=w(A)^m\quad\text{for every positive integer }m
    $$
    hold if and only if $A=0$ or there are an integer $1\le k\le n$, an $n\times n$ permutation matrix $Q$, a $k\times k$ unitary diagonal matrix $D$, a $k\times k$ permutation matrix $P$, and a matrix $B\in M_{n-k}(\mathbb{C})$ with $\|B\|_{2\to2}\le 1$ such that
    $$
    Q^* A Q=\|A\|_{2\to2}(DP\oplus B).
    $$
    Here $Q^*$ denotes the conjugate transpose and $\oplus$ denotes the block direct sum. For $k=n$, the complementary block is empty.

## Source or original work

    Bhunia, Damase and Khare, arXiv:2501.03638v2, §7, Question 7.4, p. 19.

## Definitions and assumptions

    $n$ is an integer with $n\ge 2$, and $A$ is an arbitrary complex $n\times n$ matrix. The norm throughout is induced by the Euclidean vector norm.
