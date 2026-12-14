# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Existence of the fixed black density limit for maximum crossword rook counts

## Original statement

    In a crossword grid, an across word is a maximal contiguous run of white squares in a row, and a down word is such a run in a column. Let $\mathrm{RP}(G)$ be the set of subsets of white squares of $G$ that contain exactly one square in each across word and each down word.
    
    For a fixed black square density $\kappa$ and each admissible side length $n$, set
    $$M_n(\kappa)=\max_{G}|\mathrm{RP}(G)|,$$
    where $G$ ranges over all $n\times n$ grids with exactly $\kappa n^2$ black squares. For every admissible density $\kappa$, does the finite real limit
    $$\lim_{\substack{n\to\infty\\ \kappa n^2\in\mathbb Z}} n^{-2}\ln M_n(\kappa)$$
    exist?

## Source or original work

    Joel Brewster Lewis and Robert Won, Non-attacking Rook Placements on Crossword Grids, 2026 arXiv version one, page 7, question 2.6, the limit existence question.

## Definitions and assumptions

    The fixed density $\kappa$ is rational with $0\le\kappa\le 1$. The side length $n$ is a positive integer and is admissible when $\kappa n^2$ is an integer. If $\kappa=a/b$ in lowest terms with $b>0$, this is equivalent to $b\mid n^2$. All black and white colorings with the prescribed count are allowed. The logarithm is natural.
