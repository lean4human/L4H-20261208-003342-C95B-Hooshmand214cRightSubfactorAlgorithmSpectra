# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hooshmand’s Problem 2.14(c) on exact spectra of the right subfactor algorithm

## Original statement

    Realize each of the two spectra \(\mathbb Z_{>0}\) and \(\mathbb Z_{>0}\cup\{\aleph_0\}\) as the set of all right subfactor algorithm (RSFA) numbers for a subset \(A\) of an infinite group \(G\). For each spectrum, a single pair \(G,A\) must realize it exactly.
    
    Write \(D=A^{-1}A\). Choose \(g_0\in G\) arbitrarily. At each subsequent step choose \(g_j\notin \bigcup_{i<j} Dg_i\) if this union has yet to cover \(G\). A finite run has number \(N\) when the union first covers \(G\) at \(Dg_0\cup\cdots\cup Dg_N\), so the run has \(N+1\) choices. A legal run over all natural-number indices, with every finite prefix leaving a point uncovered, has number \(\aleph_0\). Its full union may or may not cover \(G\).
    
    The source also observes that the spectrum cannot be \(\mathbb Z_{>0}\cup\{0\}\). If one translate covers \(G\), then \(D=G\) and every run stops with index \(0\).

## Source or original work

    Mohammad Hadi Hooshmand, Subindices and subfactors of infinite groups and numbers, arXiv:2604.08724v1 (9 April 2026), doi:10.48550/arXiv.2604.08724. §2.2, Problem 2.14(c), printed p. 13.

## Definitions and assumptions

    The group \(G\) is infinite and \(A\subseteq G\). The group and subset can be chosen separately for each spectrum.
