# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The classical value of complete-graph coloring at low diagonal weight (Bolduc–Jennings, §5.1)

## Original statement

    Let \(n,m\in\mathbb N\) with \(2\le m<n\), and let \(p\in\mathbb R\) with \(0<p<2/(m+2)\). Alice and Bob receive vertices \(x,y\) of \(K_n\), respectively, and each outputs one of \(m\) colors using only their own input and allowed randomness. The referee samples each ordered pair \((x,x)\) with probability \(p/n\) and each ordered pair \((x,y)\) with \(x\ne y\) with probability \((1-p)/(n(n-1))\). The players win exactly when their outputs are equal if and only if their inputs are equal.
    
    Set
    \[
    t=\frac{p(n-1)}{1-p},\qquad \lambda=1+t,\qquad
    d=m-2,\qquad s_*=\min\{n,d\lceil t/2\rceil\}.
    \]
    For \(k>0\) and \(u\ge0\) integral, write \(q=\lfloor u/k\rfloor\) and \(r=u\bmod k\), and set \(B_k(u)=kq^2+(2q+1)r\). Set \(B_0(0)=0\), which covers the case \(m=2\) since \(s_*=0\) then.
    
    Is the greatest winning probability over all classical strategies equal to
    \[
    1-p+\frac{1-p}{n(n-1)}
    \max\!\left\{\lambda n-B_m(n),\ \lambda s_*-B_d(s_*)\right\}.
    \]

## Source or original work

    Will Bolduc and Michael Jennings, Quantum Coloring Games on Complete Graphs, arXiv:2611.19002v1 (2026). §5.1, first sentence, classical closed-form clause (printed p. 28).

## Definitions and assumptions

    Each deterministic strategy is a pair of arbitrary local response tables \(A,C:[n]\to[m]\), where \([k]=\{0,\ldots,k-1\}\). After receiving the inputs the players act without communication. Shared and private randomness is independent of the referee's draw. A randomized classical strategy is therefore any probability distribution over pairs \((A,C)\), with winning probability given by the corresponding average. Synchronous and nonsynchronous tables are both allowed.
