# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hardin’s empirical recurrence for the four-row arrays of OEIS A233157

## Original statement

    For each positive integer $n$, let $a(n)$ count the $4\times n$ arrays with entries in $\{0,1,2\}$ such that horizontally or antidiagonally adjacent entries never sum to $2$. In zero-based coordinates this means $x_{i,j}+x_{i,j+1}\ne 2$ and $x_{i,j+1}+x_{i+1,j}\ne 2$ whenever the respective indices lie in the array. Prove the empirical recurrence in OEIS A233157 for every integer $n>7$:
    $$a(n)=9a(n-1)-15a(n-2)+6a(n-3).$$

## Source or original work

    R. H. Hardin, OEIS A233157 (entry dated 5 December 2013). NAME, OFFSET (1,1), and FORMULA, first line: “Empirical: a(n) = 9*a(n-1) - 15*a(n-2) + 6*a(n-3) for n>7.”

## Definitions and assumptions

    The height is fixed at $4$, the width $n$ varies, and each labelled array is counted once. Only the two specified types of adjacent pairs are constrained. The recurrence uses integer arithmetic, and its range starts at $n=8$.
