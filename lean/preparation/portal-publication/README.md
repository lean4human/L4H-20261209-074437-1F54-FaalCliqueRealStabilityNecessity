# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Are vertex connectivity or chordality necessary for real stability? (Faal’s Open Problem 1)

## Original statement

    Consider all triples $(r,G,B)$ satisfying the assumptions below and for which $C_B(G;x,y)$ is real-stable. Does either of the following implications hold for every such triple?
    
    1. If $G$ is $r$-connected, then $G$ is chordal.
    2. If $G$ is chordal, then $G$ is $r$-connected.

## Source or original work

    Hossein Teimoori Faal asks about necessity in the first sentence of Open Problem 1 in Section 7 of the 2026 preprint A Bivariate B-Restricted Clique Polynomial: From Local Neighborhoods to Global Expansion, arXiv:2602.24151v1, p. 18. The two conditions refer to Theorem 4.8.

## Definitions and assumptions

    Let $r\ge 1$ be an integer and $G$ a finite simple undirected graph containing no clique of size $r+3$. Choose a subset $B\subseteq V(G)$, allowing $B=\varnothing$, and evaluate stability at this chosen $B$. Define
    $$
    C_B(G;x,y)=\sum_{\substack{K\subseteq V(G)\\ K\text{ a clique}}} x^{|K|}y^{|K\cap B|}.
    $$
    The empty clique contributes $1$. The polynomial is real-stable if it is not identically zero and has no zero at any $(x,y)\in\mathbb{C}^2$ with $\operatorname{Im}x>0$ and $\operatorname{Im}y>0$.
    
    A graph is $r$-connected if it has more than $r$ vertices and deleting any set of fewer than $r$ vertices leaves a connected graph. A graph is chordal if every cycle of length at least four has a chord.
