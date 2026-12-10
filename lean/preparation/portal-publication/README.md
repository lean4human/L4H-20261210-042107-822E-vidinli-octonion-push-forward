# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Octonion Push-Forward for the Exceptional Vidinli Algebra

## Original statement

    Let $V_7=(\mathbb{R}^7,\veebar_7)$ be the exceptional Vidinli algebra and let $\mathbb{O}$ be the real octonion algebra. Do there exist real-linear maps $\nu:V_7\to\mathbb{O}$ and $\pi:\mathbb{O}\to V_7$ such that the following holds for every $a,b\in V_7$?
    
    $$
    a\mathbin{\veebar_7}b=\pi\bigl(\nu(a)\nu(b)\bigr)
    $$

## Source or original work

    Olcay Coşkun and Alp Eden pose the octonion question in Remark 5.9 of arXiv:2511.09395v1 (p. 23). The product is in Definition 5.1 and its coordinate formula on pp. 19–20. The linear push-forward convention is in §3.1 (4), p. 6.

## Definitions and assumptions

    In the ordered basis of Definition 5.1, write $a=(a_1,\ldots,a_7)$, $b=(b_1,\ldots,b_7)$ and $a\mathbin{\veebar_7}b=(c_1,\ldots,c_7)$. The coordinates of the product are given by
    
    $$
    \begin{aligned}
    c_1 &= a_1b_1-\sum_{i=2}^7a_i b_i
          +(a_2b_3-a_3b_2)+(a_4b_5-a_5b_4)+(a_6b_7-a_7b_6),\\
    c_i &= a_1b_i+b_1a_i \qquad (2\le i\le 7).
    \end{aligned}
    $$
    
    The product $\nu(a)\nu(b)$ is the usual multiplication of real octonions. The maps $\nu$ and $\pi$ range over all real-linear maps of the indicated types.
