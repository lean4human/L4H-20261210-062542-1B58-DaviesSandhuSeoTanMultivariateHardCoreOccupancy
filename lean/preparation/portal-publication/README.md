# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Davies et al.’s conjecture on multivariate hard-core occupancy

## Original statement

    Let $G$ be a finite simple graph, let $d_v$ be the degree of $v$, and assign a real fugacity $\lambda_v>0$ to every vertex $v$. Write $\mathcal{I}(G)$ for the family of independent sets of $G$. In the hard-core model a random independent set $I$ has probability
    $$\mathbb{P}_{G,\lambda}(I=J)=\frac{\prod_{v\in J}\lambda_v}{Z_G(\lambda)}, \qquad Z_G(\lambda)=\sum_{J\in\mathcal{I}(G)}\prod_{v\in J}\lambda_v.$$
    Does the following inequality hold for every such $G$ and $\lambda$?
    $$\mathbb{E}_{G,\lambda}|I| \ge \sum_{v\in V(G)} \frac{\lambda_v}{1+(d_v+1)\lambda_v}.$$

## Source or original work

    Ewan Davies, Juspreet Singh Sandhu, Jaehyeon Seo, and Brian Tan, Degree-sequence bounds for independent sets via multivariate local occupancy, arXiv:2605.05149v1 (2026). DOI 10.48550/arXiv.2605.05149. §1 (Introduction), printed and PDF p. 2, Theorem 1 and the paragraph immediately following it, beginning with “Theorem 1 gives the best-known progress”, specifically “Strengthening the conjecture, we believe that the multivariate version should hold for any λ in the positive orthant.”

## Definitions and assumptions

    The graph may be any finite simple graph. The real vertex fugacities $\lambda_v$ are strictly positive and have no upper bound. The empty set is included in $\mathcal{I}(G)$ and has weight $1$.
