# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Rotundo–Schwonnek Conjecture 1 on the Extended Mutually Unbiased Bases Regime

## Original statement

    Decide whether, for every integer $d\ge 2$, every real doubly stochastic $d\times d$ matrix $C$, and every pair $0<\mu,\lambda<1$, the spectral condition
    $$\sigma_2(C)^2\le \frac{1-\mu}{\mu}\frac{1-\lambda}{\lambda}$$
    implies the mixed operator norm equality
    $$\|C\|_{1/\mu\to 1/(1-\lambda)}=d^{\,1-\lambda-\mu}.$$
    The proposed value is the norm of the matrix with all entries $1/d$, corresponding to mutually unbiased bases.

## Source or original work

    Antonio F. Rotundo and René Schwonnek, An entropic uncertainty principle for mixed states, arXiv:2303.11382v1 (2023). p. 2, “How to evaluate the norm,” Conjecture 1 (Extended MUB regime), Eqs. (7) and (9), with the mixed norm in Eq. (5). Appendix B, p. 9, Lemma 1 and Eqs. (B1)–(B3) give the reduction to nonnegative real vectors.

## Definitions and assumptions

    A doubly stochastic matrix has nonnegative entries and every row and column sum equal to $1$. Here $\sigma_2(C)$ is the second largest singular value, counted with multiplicity. For finite $p,q\ge 1$, use the ordinary norm $\|x\|_p=(\sum_{i=1}^d |x_i|^p)^{1/p}$ and $\|C\|_{p\to q}=\sup_{x\ne 0}\|Cx\|_q/\|x\|_p$. The supremum can be taken over real vectors as in Lean. For every complex vector $z$, entrywise $|(Cz)_i|\le (C|z|)_i$ and $\||z|\|_p=\|z\|_p$, so the complex and real suprema agree.
