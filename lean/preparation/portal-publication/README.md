# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Attainable channel distinguishability numbers for unistochastic classical actions

## Original statement

    For a fixed unistochastic classical action $T$ on a $d$-dimensional system, let $M(T)$ be the maximum size of a family of quantum channels with classical action $T$ that can be perfectly distinguished by a single use of the unknown channel. One common input state and a measurement of the joint output are allowed. The input may be entangled with an auxiliary system.
    
    For every positive integer $d$ and every integer $n$ with $d\le n\le d^2$, is there a $d\times d$ unistochastic matrix $T$ with $M(T)=n$? Equivalently, for this same $T$ there must be a distinguishable family of $n$ channels and no distinguishable family of $n+1$ channels.

## Source or original work

    Korzekwa, Czachórski, Puchała and Życzkowski, “Distinguishing classically indistinguishable states and channels”, arXiv:1812.09083v3 (2019), § IV.A, p. 9, before Eq. (53). The statement uses the unistochastic actions studied in § IV.A. Proposition 17 gives the endpoints $M(I_d)=d$ and $M(W)=d^2$. Proposition 26 gives the remaining value $M(T)=3$ in dimension $2$, for example when $a=b=1/3$ in Eq. (80).

## Definitions and assumptions

    All channels act on complex $d\times d$ matrices and are completely positive and trace preserving. In the distinguished basis, the classical action of a channel $\Phi$ is $T_{kl}=\langle k|\Phi(|l\rangle\langle l|)|k\rangle$. Unistochastic means that there exists a complex unitary matrix $U$ with $T_{kl}=|U_{kl}|^2$ for every $k,l$.
    
    Use an unnormalized Choi matrix $J$ in output–input order. For a channel of classical action $T$, its conditions are
    $$
    J\succeq 0,\qquad \sum_{k=1}^d J_{(k,l),(k,l')}=\delta_{ll'},\qquad J_{(k,l),(k,l)}=T_{kl}.
    $$
    A common pure input with an auxiliary system of dimension $d$ can be written as $\sum_{r,l=1}^d B_{rl}|l\rangle\otimes|r\rangle$, with $\sum_{r,l=1}^d |B_{rl}|^2=1$. The output of the channel with Choi matrix $J_s$ is
    $$
    \rho_s=(I_d\otimes B)J_s(I_d\otimes B)^\dagger.
    $$
    Perfect distinguishability is equivalent to $\rho_s\rho_t=0$ for all distinct $s,t$. Restriction to a pure input uses the fact that a mixed input with perfectly distinguishable outputs has the same property for every pure component of positive weight. Schmidt rank at most $d$ then gives the auxiliary dimension bound.
