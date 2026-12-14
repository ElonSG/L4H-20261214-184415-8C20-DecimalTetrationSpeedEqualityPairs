# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Equality in the decimal congruence speed bound for two factors

## Original statement

    Classify the ordered pairs $(q,m)$ for which the eventual constant decimal congruence speed of $qm$ equals the smaller of those of $q$ and $m$.
    
    For each $x>1$ with $10\nmid x$, set $T_0(x)=1$ and $T_{h+1}(x)=x^{T_h(x)}$ for $h\ge0$. Let $s_h(x)$ be the largest nonnegative integer $n$ with $T_{h+1}(x)\equiv T_h(x)\pmod{10^n}$. For $b\ge1$, the speed at height $b$ is $v_b(x)=s_b(x)-s_{b-1}(x)$. Write $V(x)$ for the value of this speed on a constant tail starting at a positive height.
    
    For a positive integer $k$ and a nonnegative integer $x$, let $C_k(x)$ denote the conjunction of the following conditions.
    
    $$
    \begin{aligned}
    &2\mid x\quad\text{or}\quad x\equiv1\pmod{2^k}\quad\text{or}\quad x\equiv-1\pmod{2^k},\\
    &5\mid x\quad\text{or}\quad x^4\equiv1\pmod{5^k}.
    \end{aligned}
    $$
    
    Show that $q,m,qm$ each have a unique eventual constant speed. For each positive integer $k$, put $N_k=10^{k+1}$ and take the least nonnegative residues $i=q\bmod N_k$ and $j=m\bmod N_k$. Prove that the equality $V(qm)=\min\{V(q),V(m)\}=k$ holds exactly for the pairs whose residues satisfy
    
    $$
    C_k(i)\land C_k(j)\land \neg C_{k+1}(ij).
    $$
    
    Show that these families exhaust the equality cases.

## Source or original work

    Marco Ripà and Gabriele Di Pietro, A compact notation for peculiar properties characterizing integer tetration, Notes on Number Theory and Discrete Mathematics 32(3), 477–496 (2026). DOI 10.7546/nntdm.2026.32.3.477-496. Section 3, Conclusion, p. 487, paragraph asking for a comprehensive description of the equality pairs.

## Definitions and assumptions

    Let $q,m>1$ be integers and assume $10\nmid qm$.
