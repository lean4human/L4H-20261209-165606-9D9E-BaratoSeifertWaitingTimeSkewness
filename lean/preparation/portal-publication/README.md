# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Barato–Seifert’s waiting-time skewness and randomness ordering

## Original statement

    Barato and Seifert asked whether higher-order waiting-time moments detect departures from a single enzyme cycle more effectively in arbitrary networks. This question takes the comparison between skewness and randomness. The thresholds for a single cycle are $2$ for skewness and $1$ for randomness.
    
    Start at the reset state $r$ and measure the time until the first marked product-release transition $p\to r$. For the matrix formulation, let $G$ have diagonal entries $G_{ii}=-\sum_{j\ne i}k_{ij}$. For $i\ne j$, put $G_{ij}=k_{ij}$ except that the marked entry $G_{pr}$ is set to zero. This removes the transition at which the clock stops while retaining its rate in the total exit rate. Put $A=-G$ and define the moment vectors and the moments at reset by
    $$
    m_0=\mathbf 1,\qquad m_{n+1}=(n+1)A^{-1}m_n,\qquad t_n=m_n(r).
    $$
    Write
    $$
    v=t_2-t_1^2,\qquad
    \mathcal R=\frac{v}{t_1^2},\qquad
    \mathcal S=\frac{t_3-3t_1v-t_1^3}{(\sqrt v)^3}.
    $$
    For every network satisfying the hypotheses, does $\mathcal S\le 2$ imply $\mathcal R\le 1$?

## Source or original work

    Andre C. Barato and Udo Seifert, Skewness and Kurtosis in Statistical Kinetics, arXiv:1510.03279v1 (12 October 2015). Journal DOI 10.1103/PhysRevLett.115.188103. PDF p. 4, the open question after the discussion of Fig. 2(b) and the preceding numerical comparison of skewness and randomness. PDF p. 2, Eqs. (3)–(5), defines the moments and the two statistics. Supplemental material, PDF p. 6, §I, specifies a common irreversible product-forming step.

## Definitions and assumptions

    The quantifiers range over $m\in\mathbb N$, real rate arrays $k$ on pairs of states in $\mathrm{Fin}(m)$, and marked release and reset endpoints $p,r\in\mathrm{Fin}(m)$. Off-diagonal rates are nonnegative, $k_{pr}>0$, every state can reach $p$ by positive-rate steps (including the length-zero path at $p$), and $v>0$.
