# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Tightness of the lossy-qubit partial joint-measurability bound (Lobo–Balanzó-Juandó–Pironio, Eq. (36))

## Original statement

    Consider two lossy projective qubit measurements with unit Bloch vectors $r_1,r_2\in\mathbb{R}^3$ and common detection efficiency $\eta\in[0,1]$. Set $G_1=\{+,-\}$ and $G_2=\varnothing$. If these measurements are $G$-jointly measurable, must
    $$
    \eta\bigl(2+\lVert r_1\times r_2\rVert\bigr)\le 2
    $$
    hold for every such pair and efficiency?
    
    In terms of the angle $\theta=\arccos\lvert r_1\cdot r_2\rvert$ between the unoriented Bloch axes, this is the necessity of the efficiency bound $\eta\le 2/(2+\sin\theta)$ in Eq. (36).

## Source or original work

    Edwin Peter Lobo, Maria Balanzó-Juandó, and Stefano Pironio, Generalized measurement incompatibility, arXiv:2605.16151v1 (15 May 2026), doi:10.48550/arXiv.2605.16151. §IV.B, case (d), p. 8 (PDF p. 8), Eq. (36) and the following paragraph reporting numerical tightness up to machine precision.

## Definitions and assumptions

    For each setting $y\in\{1,2\}$, the two click effects are $B^\eta_{\pm\mid y}=\eta(I\pm r_y\cdot\sigma)/2$, where $\sigma=(X,Y,Z)$ is the vector of Pauli matrices. The no-click effect is $B^\eta_{\varnothing\mid y}=(1-\eta)I$.
    
    In Definition 2, a witness consists of positive semidefinite operators $E_{\beta,b\mid y}$ for a classical guess $\beta\in\{+,-\}$ and an outcome $b\in\{+,-,\varnothing\}$. For each setting their sum over $\beta,b$ is $I$, the sum over $b$ is independent of $y$, and the sum over $\beta$ is $B^\eta_{b\mid y}$. At the first setting a click sign must agree with $\beta$. The second setting imposes no deterministic outcome constraint.
