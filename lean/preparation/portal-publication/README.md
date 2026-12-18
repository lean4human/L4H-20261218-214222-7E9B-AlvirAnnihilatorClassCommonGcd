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

## Source attribution

Authors: Rachael Alvir

Location: arXiv version 1, Section 4, Conjecture 12, page 7. Theorem 5 and Theorem 6 on pages 3–4 set the convention for annihilator classes.

Rachael Alvir posed Conjecture 12 in the 2015 preprint.

Previous manuscript commit: `c0965033fcdf2c3b139fa12261ef59c4a594d90c`

## 中文题名

Alvir 猜想 12 关于商环中零化子等价类与最大公因子的关系

## 中文题面

设 $D$ 为唯一分解整环，$I$ 为 $D$ 的理想，$\Lambda$ 为任意指标集。假设
$$
I=\bigcup_{\alpha\in\Lambda}\langle n_\alpha\rangle,\qquad n_\alpha\in D,
$$
是主理想的极小并表示，即删去任意一项都会改变这个并集。设 $\phi:D\to D/I$ 为自然商同态。对 $D/I$ 中的元素 $r,s$，定义 $[r]=[s]$ 当且仅当 $\operatorname{ann}(r)=\operatorname{ann}(s)$，其中 $\operatorname{ann}(r)=\{t\in D/I:rt=0\}$。

Alvir 猜想断言，对任意 $a\in D$，以及 $a$ 与所有 $n_\alpha$ 的任意一个共同的最大公因子 $g$，有
$$
[\phi(a)]=[\phi(g)].
$$
等价地，对任意 $t\in D$，有
$$
at\in I\iff gt\in I.
$$

## 中文假设

主理想并的极小性指删去任意一项都会改变并集，等价地，对任意 $\alpha,\beta\in\Lambda$，若 $n_\beta\mid n_\alpha$，则 $\beta=\alpha$。指标集可以是无限集。最大公因子满足 $g\mid a$，对每个 $\alpha\in\Lambda$ 有 $g\mid n_\alpha$，并且
$$
\forall d\in D,\quad
(d\mid a\ \land\ (\forall\alpha\in\Lambda,\ d\mid n_\alpha))\implies d\mid g.
$$
与定理 5 一样，零化子等价类包括零元和单位元的等价类。变量 $a$ 遍历 $D$ 的全体元素。

## 中文来源说明

Rachael Alvir，《商环的零因子图》，arXiv:1508.02432v1，2015 年 8 月 10 日，第 4 节猜想 12，第 7 页。
