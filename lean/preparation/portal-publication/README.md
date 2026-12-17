# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Is the density of two ninths a weak jump for three-uniform hypergraphs?

## Original statement

    Is the density \(2/9\) in the weak-jump set \(A_3\) for three-uniform hypergraphs?

## Source or original work

    Rahil Baber and John Talbot, Hypergraphs Do Jump, Combinatorics, Probability and Computing 20 (2011), 161–171. Cited text in arXiv:1004.3733v2. Section 3, Open problems, printed page 10 of arXiv version two, first paragraph, last question.

## Definitions and assumptions

    Each hypergraph is finite and simple, and every edge contains exactly three vertices. Write \(d(G)=|E(G)|/\binom{|V(G)|}{3}\) for its edge density. Let \(A_3\) be the set of \(\alpha\in[0,1]\) for which there exists \(\beta>\alpha\) with the following property. For every sequence \((G_n)\) with \(|V(G_n)|\to\infty\) and \(\liminf_{n\to\infty}d(G_n)>\alpha\), there is a sequence of induced subhypergraphs \(H_n\subseteq G_n\) with \(|V(H_n)|\to\infty\) and \(\liminf_{n\to\infty}d(H_n)>\beta\). For the same \(\beta\), the assertion with \(\liminf_{n\to\infty}d(G_n)\ge\alpha\) must fail for at least one growing host sequence.
    
    The balanced complete tripartite construction has density tending to \(2/9\). Its induced subhypergraphs of growing order have limiting upper density at most \(2/9\). It therefore witnesses failure of the non-strict assertion for every \(\beta>2/9\). At this density, membership in \(A_3\) is equivalent to the ordinary jump property asked about by Baber and Talbot.
