# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Cohen–Macaulayness of the lattice-point posets of preorder polytopes

## Original statement

    For every preorder $\tau$ on a nonempty finite set $E$, is the order complex $\Delta(P_\tau)$ Cohen–Macaulay over the integers and over every field?
    
    Equivalently, for every face $F$ of $\Delta(P_\tau)$, including the empty face, every coefficient ring $R$ that is either $\mathbb{Z}$ or a field, and every integer $j$ with $-1\le j<\dim\operatorname{lk}_{\Delta(P_\tau)}F$, does
    $$
    \widetilde{H}_j\bigl(\operatorname{lk}_{\Delta(P_\tau)}F;R\bigr)=0
    $$
    hold? The reduced homology in degrees below minus one vanishes by definition.

## Source or original work

    Christos A. Athanasiadis and Frédéric Chapoton, Polytopes and posets associated to preorders, arXiv version one, 2026. Printed page thirteen, Section Four, subsection Three, Question Four dot Six, second question.

## Definitions and assumptions

    An order ideal $I\subseteq E$ is a downward-closed subset for $\tau$. The lattice points of the preorder polytope form the poset
    $$
    P_\tau=\left\{a\in\mathbb{Z}_{\geq 0}^{E}:\ \sum_{e\in I}a_e\le |I|\ \text{for every order ideal } I\right\},
    \qquad a\le b\ \Longleftrightarrow\ a_e\le b_e\ \text{for every }e\in E.
    $$
    There is one coordinate for each element of $E$, including elements equivalent under $\tau$. The faces of the full order complex $\Delta(P_\tau)$ are the chains of $P_\tau$, including the empty chain. For a face $F$, its link consists of all faces $S$ disjoint from $F$ such that $F\cup S$ is a face. The dimension of the link is the largest cardinality of one of its faces minus one.
