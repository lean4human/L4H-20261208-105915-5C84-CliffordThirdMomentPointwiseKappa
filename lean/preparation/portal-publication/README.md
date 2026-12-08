# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Pointwise nonnegativity of the qudit Clifford third-moment coefficient

## Original statement

    Let $d$ be an odd prime, $n$ a positive integer, and $|\Psi\rangle$ a normalized pure state in $\mathcal{H}_d^{\otimes n}$, where $\mathcal{H}_d=\mathbb{C}^d$. For each stochastic Lagrangian subspace $\mathcal{T}\in\Sigma(d)$, define
    
    $$r(\mathcal{T})=\sum_{(x;y)\in\mathcal{T}} |x\rangle\langle y|,\qquad R(\mathcal{T})=r(\mathcal{T})^{\otimes n}.$$
    
    $$\kappa(\Psi,\mathcal{T})=\operatorname{tr}\!\left[R(\mathcal{T})(|\Psi\rangle\langle\Psi|)^{\otimes 3}\right].$$
    
    Does $\kappa(\Psi,\mathcal{T})\ge 0$ hold for every such $d$, $n$, $|\Psi\rangle$, and $\mathcal{T}$?

## Source or original work

    Huangjun Zhu, Chengsi Mao, and Changhao Yi, Third moments of qudit Clifford orbits and 3-designs based on magic orbits, arXiv:2410.13575v1 (2024). DOI 10.48550/arXiv.2410.13575. §VII.1, Conjecture 2, Eq. (147), p. 30, the pointwise lower bound. Lemma 20, Eq. (142), establishes that the coefficient is real and that $\kappa(\Psi,\mathcal{T})\le 1$ under the same hypotheses. Appendix F.1 proves the bound via Lemma 17. The paragraph immediately after Eq. (147) explains how the pointwise nonnegativity and Lemma 20 yield the inequalities in Eq. (147).

## Definitions and assumptions

    $\Sigma(d)$ consists of all three-dimensional linear subspaces $\mathcal{T}\subseteq\mathbb{F}_d^3\oplus\mathbb{F}_d^3$ such that $x\cdot x-y\cdot y=0$ for every $(x;y)\in\mathcal{T}$ and $(\mathbf{1};\mathbf{1})\in\mathcal{T}$, where $\mathbf{1}=(1,1,1)$. The state satisfies $\langle\Psi|\Psi\rangle=1$. The operator $R(\mathcal{T})$ is transported to three copies of the $n$-qudit space by regrouping the tensor factors.
