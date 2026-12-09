# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    García Fernández–Paletta–Retore Conjectures 1 and 2 on the minimum depth of open-boundary integrable circuits

## Original statement

    Write $d_{\min}(N,\kappa_-)$ for the least depth over all placements of exactly $\kappa_-$ inhomogeneities equal to $-\kappa$ in an open chain of $N$ sites. Are both of the following formulas valid over their stated ranges?
    
    - Conjecture 1. For every odd $N$ and every integer $0<\kappa_-\le (N-1)/2$, $d_{\min}(N,\kappa_-)=(N+3)/2-\kappa_-$.
    - Conjecture 2. For every even $N$ and every integer $0<\kappa_-\le N/2$, $d_{\min}(N,\kappa_-)=(N+4)/2-\kappa_-$.

## Source or original work

    Miguel García Fernández, Chiara Paletta, and Ana L. Retore. Open-boundary integrable quantum circuits with different geometries. arXiv:2607.02093v1, 2 July 2026. §3.2.1, printed and PDF p. 19, Conjectures 1 and 2, equations (60) and (62). Proposed placements are in (61) and (63). The gate products are Theorems 1 and 2, equations (42) and (53), on pp. 13–14. See also §3.1.2, p. 15, steps 1–3, and Figure 6 with its discussion on pp. 18–19.

## Definitions and assumptions

    Number the sites $1,\ldots,N$ and write $S$ for the set carrying $-\kappa$. All other sites carry $+\kappa$. Use the one-period circuit of Theorem 1 when $N\notin S$ and Theorem 2 when $N\in S$. The gate $U_{j,j+1}$ acts on sites $j,j+1$. The boundary gates $K_1^R$ and $\widetilde K_N^L$ act on sites $1$ and $N$, respectively.
    
    The rightmost factor acts first. In time order, the bulk gates with $j\notin S$ run in decreasing order of $j$, followed by $K_1^R$ and the bulk gates with $j\in S$ in increasing order of $j$. In both bulk lists $1\le j<N$. The gate $\widetilde K_N^L$ runs first if $N\notin S$ and last if $N\in S$.
    
    The depth of a gate list is the least number of sequential layers in which it fits. Gates with disjoint supports may share a layer. Whenever two gates share a site, the earlier gate in the original time order must be assigned a strictly earlier layer. The outer minimum runs over all sets $S\subseteq\{1,\ldots,N\}$ with $|S|=\kappa_-$.
