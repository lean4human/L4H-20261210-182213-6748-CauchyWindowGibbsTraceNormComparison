# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Finite-parameter trace-norm comparison of Cauchy-window Gibbs states

## Original statement

    For every $A>0$ and every real $\alpha\ge2$, set
    $$
    D=\frac{A}{\alpha},\qquad
    T=\operatorname{Tr}(X_A^\alpha),\qquad
    Q=\frac{D}{2\pi}=\operatorname{Tr}(X_D).
    $$
    Show that $0<T\le Q$. Put $\rho=X_A^\alpha/T$, $\sigma=U_DP_DU_D^*=X_D/Q$ and $\delta=1-T/Q$. Prove the trace-norm comparison with the exact state at width $D$
    $$
    \|\rho-\sigma\|_1\le 2\sqrt{\delta}.
    $$
    Deduce the uniform estimate for every bounded complex-linear operator $B$ on the same Hilbert space
    $$
    \big|\operatorname{Tr}(B\rho)-\operatorname{Tr}(B\sigma)\big|
    \le 2\sqrt{\delta}\,\|B\|_{\mathrm{op}}.
    $$

## Source or original work

    loning, “Research: Gibbs states of the Cauchy window at slowly growing Rényi order,” trureturing-books issue #9576, 10 December 2026. Frozen issue body, lines 3 and 7, with the proof route on line 5.

## Definitions and assumptions

    For $C>0$, let $P_C$ be the positive trace-one integral operator on $L^2([-C,C],dx/(2C);\mathbb C)$ with kernel $(1-i(x-y)/2)^{-1}$, integrated against $dy/(2C)$. Let $H=L^2([-1,1],du;\mathbb C)$ and let $U_C f(u)=f(Cu)/\sqrt2$ be the unitary map onto $H$. Define $X_C=\frac{C}{2\pi}U_CP_CU_C^*$. Equivalently, on $H$ its integral kernel with respect to $dv$ is
    $$
    \frac{C}{4\pi}\left(1-\frac{iC(u-v)}{2}\right)^{-1}.
    $$
    The operators $X_C$ are nonzero positive trace-class contractions with trace $C/(2\pi)$. Powers are real spectral powers. The trace norm is the full Schatten $1$-norm $\|S\|_1=\operatorname{Tr}\sqrt{S^*S}$. The finite comparison starts from this Cauchy operator family, already at the fixed-window limit in Appendix H.
