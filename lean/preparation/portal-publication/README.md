# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The attained coherence maximum for finite qubit Lüders measurements

## Original statement

    Let $\rho$ be any qubit density matrix in the computational basis, and let $n\ge 2$. An admissible $n$-outcome POVM is a family $E=(E_i)_{i=0}^{n-1}$ with $E_i\succeq 0$ and $\sum_{i=0}^{n-1}E_i=I$. Zero effects are allowed. The nonselective Lüders output is
    $$\Phi_E(\rho)=\sum_{i=0}^{n-1}\sqrt{E_i}\,\rho\,\sqrt{E_i},$$
    where each square root is positive semidefinite. Define the $\ell_1$ coherence $C(\sigma)=\sum_{j\ne k}|\sigma_{jk}|$, the initial coherence $s=C(\rho)$ and the Bloch vector length
    $$R=\sqrt{\bigl(\operatorname{Re}(\rho_{00}-\rho_{11})\bigr)^2+4|\rho_{01}|^2}.$$
    
    Prove that $\lambda=(s+R)/2$ is the maximum of $C(\Phi_E(\rho))$ over all admissible $E$, including attainment for each $\rho$ and $n$. Prove that the optimal gain $\lambda-s$ is zero exactly when $\rho_{00}=\rho_{11}$ and that it is at most $1/2$, with equality exactly when $\rho=\operatorname{diag}(1,0)$ or $\rho=\operatorname{diag}(0,1)$.

## Source or original work

    Sanuja D. Mohanty, Gautam Sharma, Sk Sazim, Biswajit Pradhan and Arun K. Pati. Creation of quantum coherence with general measurement processes. arXiv:2004.10875v2 (2021). Quantum Information Processing 21, 48 (2022). DOI 10.1007/s11128-021-03394-5. arXiv:2004.10875v2, §III.B, p. 4, Eq. (18) and the closing paragraph on the analytic maximum and extremal gain states, extended to finite outcome counts in §VI, p. 8, final paragraph. The coherence and measurement conventions are on p. 2, Eq. (2) and the opening of §II.

## Definitions and assumptions

    The input satisfies $\rho\in\mathbb{C}^{2\times 2}$, $\rho\succeq 0$ and $\operatorname{tr}(\rho)=1$. The number of outcomes $n$ is a natural number with $n\ge 2$. All effects act on the same qubit and obey the positivity and completeness conditions in the statement.
