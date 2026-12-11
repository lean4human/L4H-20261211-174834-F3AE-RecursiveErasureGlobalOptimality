# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Global optimality of recursive erasure in nonrotating BTZ

## Original statement

    For nonrotating BTZ and every positive finite gap budget $m$, prove
    $$E_{\leq m}^{\max}=C-\mathcal{P}_{m}(C-L_{1}).$$
    Here $E_{\leq m}^{\max}$ is the supremum of the total length erased by any geometrically erasable union of one to $m$ intervals on the boundary circle of circumference $C$. Starting with the complement of a single erased gap of length $L_1$, the one-gap threshold, $\mathcal P_m(C-L_1)$ is the infimum of the total length of exactly $m$ retained intervals obtained by allowed recursive splits.

## Source or original work

    Avik Chakraborty, Tanay Kibe, Ayan Mukhopadhyay, and Nicolas Pinochet, How Black Holes Hide Information: Geometrized Eigenstate Thermalization, arXiv 2612.15638 version one, 2026. Section Four dot Four, Conjecture Four dot Eight, Equation Ninety-Five.

## Definitions and assumptions

    Use the leading-order continuum annular entropy model. The cutoff is removed so that every finite configuration of positive intervals is resolved. Let $C>0$ and $\mu=\pi/\beta>0$, where $\beta$ is the inverse temperature. After removing the common positive entropy factor and the common endpoint constant, the interval and horizon costs and the one-gap threshold are
    $$s_\mu(t)=\log\sinh(\mu t),\qquad H=\mu C,\qquad L_1=\frac{1}{2\mu}\log\!\left(\frac{2}{1+e^{-2\mu C}}\right).$$
    In a cyclic erased and retained profile with $1\leq n\leq m$, all gap lengths $g_i$ and retained lengths $a_i$ are positive, and $\sum_i(g_i+a_i)=C$. Let $G$ be the erased union and $A$ its complement. For $Z=G$ or $Z=A$, let $F_Z$ be the minimum, over cuts in the complement of $Z$ and noncrossing perfect matchings of the resulting ordered endpoints, of the sum of $s_\mu(y-x)$ for all endpoint pairs $x<y$. Geometric erasability is the weak comparison $F_A-F_G\geq H$, including coexisting minimizing surfaces. The unrestricted supremum optimizes $\sum_i g_i$ over all such profiles.
    
    The starting retained interval has length $C-L_1$. A disk-rule split of a parent of length $\ell$ removes an interior gap $x$ and leaves two children of lengths $u$ and $v$, with
    $$u,x,v>0,\qquad u+x+v=\ell,\qquad s_\mu(\ell)+s_\mu(x)\leq s_\mu(u)+s_\mu(v).$$
    A construction with $m$ leaves has $m-1$ such splits and $m$ erased gaps on the circle including the initial gap. For $m=1$, $\mathcal P_1(\ell)=\ell$. The two extremal values are taken as a supremum and an infimum.
