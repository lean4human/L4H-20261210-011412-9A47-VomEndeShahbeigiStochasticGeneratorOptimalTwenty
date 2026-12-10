# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Vom Ende–Shahbeigi conjecture on the optimal 20-factor bound for 3 × 3 stochastic matrices

## Original statement

    Let $G$ be the set in Eq. (10) of the paper. Is every real $3\times3$ column-stochastic matrix a product of 20 matrices from $G$, and does there exist a real $3\times3$ column-stochastic matrix that cannot be written as a product of 19 matrices from $G$?

## Source or original work

    Frederik vom Ende and Fereshte Shahbeigi, “Generating Sets of Stochastic Matrices,” arXiv:2411.18946v2 (1 February 2025). §4 (Outlook), p. 15 (PDF p. 15), first paragraph, “is the upper bound NG (S) ≤ 20 in Theorem 3 optimal? We conjecture that this is true”.

## Definitions and assumptions

    Write $s(3)$ for the real $3\times3$ matrices with nonnegative entries and each column summing to $1$. The set $G$ is given by
    
    $$
    \begin{aligned}
    G &= \{P\}\cup\operatorname{conv}_{\mathbb R}\{I_3,V_1,V_2,V_3\},\\
    P &= \begin{pmatrix}0&1&0\\1&0&0\\0&0&1\end{pmatrix},
    & V_1 &= \begin{pmatrix}1&0&1\\0&1&0\\0&0&0\end{pmatrix},\\
    V_2 &= \begin{pmatrix}1&0&1\\0&0&0\\0&1&0\end{pmatrix},
    & V_3 &= \begin{pmatrix}0&0&1\\1&0&0\\0&1&0\end{pmatrix}.
    \end{aligned}
    $$
    
    Here $I_3$ is the identity. Factors may repeat and are combined by ordinary matrix multiplication. Since $I_3\in G$, any product of at most $m$ factors can be padded to exactly $m$ factors.
