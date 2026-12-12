# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Equal Nieuwland numbers for the regular tetrahedron, cuboctahedron and truncated octahedron

## Original statement

    Let $T$, $C$ and $O_{\mathrm{tr}}$ be a regular tetrahedron, a cuboctahedron and a truncated octahedron with regular faces. Steininger and Yurkevich conjecture that their Nieuwland numbers coincide.
    $$
    \nu(T)=\nu(C)=\nu(O_{\mathrm{tr}}).
    $$

## Source or original work

    Jakob Steininger and Sergey Yurkevich, The Nieuwland number of the Octahedron, arXiv preprint 2609.10788, version one, September 2026. Section Three, Remarks and discussion, printed page seven, equation eight. Section One, on printed pages one and two, defines the Nieuwland number and describes the projection matrices.

## Definitions and assumptions

    For a finite vertex set $V\subset\mathbb R^3$ of a convex polyhedron and a real matrix $M\in\mathbb R^{2\times 3}$ with $MM^{\mathsf T}=I_2$, write $H_M(V)=\operatorname{conv}\{Mv:v\in V\}$ for the convex hull of its orthogonal projection. The Nieuwland number is
    $$
    \nu(V)=\sup\bigl\{\mu>0:
    \exists M_1,M_2\in\mathbb R^{2\times 3}\ \exists t\in\mathbb R^2,\ 
    M_1M_1^{\mathsf T}=I_2,\ M_2M_2^{\mathsf T}=I_2,\ 
    \mu H_{M_1}(V)+t\subseteq\operatorname{int} H_{M_2}(V)
    \bigr\}.
    $$
    Here $\operatorname{int}$ denotes the open interior in the Euclidean plane, and $\mu H+t=\{\mu x+t:x\in H\}$. The two projection matrices are chosen independently for each admissible scale.
    
    For $T$, take the four vertices $(\pm\tfrac12,\pm\tfrac12,\pm\tfrac12)$ with an even number of negative signs. For $C$ and $O_{\mathrm{tr}}$, respectively, take all signed coordinate permutations of $(0,1,1)$ and $(0,1,2)$. Each solid is the convex hull of its vertices.
