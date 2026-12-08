# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Christos Pelekis’s conjecture on entropy maximization by circular hypergraphs

## Original statement

    Let $r,n$ be integers with $3\le r<n$. Write $\mathcal D_{n,n,r}$ for the class of $r$-uniform multihypergraphs on $n$ vertices with exactly $n$ edges, counted with multiplicity. Given $H\in\mathcal D_{n,n,r}$, orient each edge independently toward one of its vertices, chosen uniformly, and let $X_H$ be the number of vertices with positive in-degree.
    
    On the cyclic vertex set $\mathbb Z/n\mathbb Z$, let $\mathcal C_{n,r}$ have one edge $\{i,i+1,\ldots,i+r-1\}$ for each $i\in\mathbb Z/n\mathbb Z$. Is it true that for every such $r,n$ and every $H\in\mathcal D_{n,n,r}$,
    $$
    \mathrm H(X_H)\le \mathrm H(X_{\mathcal C_{n,r}})?
    $$

## Source or original work

    Christos Pelekis, “On the Shannon entropy of the number of vertices with zero in-degree in randomly oriented hypergraphs”, arXiv:1808.04166v1 (2018). Christos Pelekis, “On the Shannon entropy of the number of vertices with zero in-degree in randomly oriented hypergraphs”, Le Matematiche 74(1) (2019), pp. 119–130. DOI 10.4418/2019.74.1.8. arXiv:1808.04166v1, §4, p. 10, unnumbered conjecture immediately before Conjecture 4.1. Journal version, §4, pp. 128–129 (definition and conjecture), with the conjecture on p. 129. The multihypergraph and orientation conventions are in §1.

## Definitions and assumptions

    The $n$ edge occurrences may repeat and vertices may be isolated. Each edge is a set of $r$ distinct vertices, and each occurrence has its own independent choice. Shannon entropy is measured in bits, $\mathrm H(X)=-\sum_{k=0}^n p_k\log_2 p_k$ for $p_k=\Pr(X=k)$, with $0\log_2 0=0$.
