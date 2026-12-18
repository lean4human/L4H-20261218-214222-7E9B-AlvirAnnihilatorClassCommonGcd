# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Alvir’s Conjecture 12 on annihilator classes and greatest common divisors in quotient rings

## Original statement

    Let $D$ be a unique factorization domain, $I$ an ideal of $D$, and $\Lambda$ an arbitrary index set. Suppose that
    $$
    I=\bigcup_{\alpha\in\Lambda}\langle n_\alpha\rangle,\qquad n_\alpha\in D,
    $$
    is an irredundant union of principal ideals. Let $\phi:D\to D/I$ be the canonical quotient homomorphism. For elements $r,s$ of $D/I$, define $[r]=[s]$ if and only if $\operatorname{ann}(r)=\operatorname{ann}(s)$, where $\operatorname{ann}(r)=\{t\in D/I:rt=0\}$.
    
    Alvir's conjecture asserts that, for every $a\in D$ and every greatest common divisor $g$ of $a$ and all the $n_\alpha$ together,
    $$
    [\phi(a)]=[\phi(g)].
    $$
    Equivalently, for every $t\in D$,
    $$
    at\in I\iff gt\in I.
    $$

## Source or original work

    Rachael Alvir, Zero Divisor Graphs of Quotient Rings, arXiv:1508.02432v1, 10 August 2015, Section 4, Conjecture 12, page 7.

## Definitions and assumptions

    Minimality of the union means that omitting any one principal ideal changes the union. Equivalently, for all $\alpha,\beta\in\Lambda$, $n_\beta\mid n_\alpha$ implies $\beta=\alpha$. The index set may be infinite. The gcd is characterized by $g\mid a$, $g\mid n_\alpha$ for every $\alpha\in\Lambda$, and
    $$
    \forall d\in D,\quad
    (d\mid a\ \land\ (\forall\alpha\in\Lambda,\ d\mid n_\alpha))\implies d\mid g.
    $$
    The annihilator classes include those of zero and units, as in Theorem 5. The quantifier over $a$ ranges over all elements of $D$.
