# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Trureturing’s one-step clean reduction question for type twenty-one simplices

## Original statement

    For every positive integer $n$ and every partition $x$ of $n$ of convexity index five, consider each choice of five affinely independent partitions $v_1,\ldots,v_5$ of $n$ that represent $x$ with coefficient type $t_{21}$. Suppose $x$ is the unique lattice point in the relative interior of $S=\operatorname{conv}(v_1,\ldots,v_5)$. Must there exist a lattice point $q$ on the relative boundary of $S$, distinct from its five vertices, and a vertex $v_j$ such that replacing $v_j$ by $q$ gives a four-dimensional simplex whose lattice points are exactly its five vertices and $x$, with $x$ in its relative interior?

## Source or original work

    Trureturing team, A counterexample to universal one-step clean reduction for type twenty-one, the Problem and Gap sections and the first row of the Triage table. The companion Blueprint gives the exact quantifiers in Definition One point One and its commentary. The question is motivated by Vladimir A. Shlyk’s discussion of vertex replacement in Section Three point Four, pages Eleven and Twelve, of On the Vertex Growth Rate of Integer Partition Polytopes and Their Non-Vertex Structure, first arXiv version, 2026. Shlyk describes a boundary point at the barycenter of a three-dimensional face and reports the reduction as unproven.

## Definitions and assumptions

    A partition of $n$ is a multiplicity vector $p\in\mathbb{Z}_{\ge 0}^{n}$ with $\sum_{s=1}^{n} s p_s=n$. Its convexity index is the least number of distinct other partitions of $n$ that express it as a convex combination with strictly positive real weights. Type $t_{21}$ means the five weights $\frac{1}{21}(7,5,4,4,1)$ up to permutation. Lattice points are taken in $\mathbb{Z}^n$. The number of extra boundary lattice points is unrestricted. The inserted point may be any nonvertex lattice point on the relative boundary of the starting simplex.

## Source attribution

Authors: Trureturing

Location: Trureturing problem dossier, Problem and Gap sections and the first row of the Triage table. Companion Blueprint, Definition One point One and its commentary.

Registration kind: `written-result`

Vladimir A. Shlyk introduced the coefficient type and reported its vertex-replacement reduction as unproven in Section Three point Four. Trureturing posed the exact question for every specified starting simplex with a unique interior lattice point and unrestricted extra boundary cardinality. The team gave a counterexample to that formulation.

Previous manuscript commit: `7243805e1476bb18ff9caae09516af0553c5cac3`

## 中文题名

Trureturing 的二十一型单纯形一步洁净化问题

## 中文题面

对任意正整数 $n$ 和 $n$ 的任意凸性指标为五的分拆 $x$，考虑每一组给出 $x$ 的 $t_{21}$ 型表示的五个仿射无关分拆 $v_1,\ldots,v_5$。设 $x$ 是 $S=\operatorname{conv}(v_1,\ldots,v_5)$ 相对内部唯一的格点。是否一定存在 $S$ 相对边界上异于其五个顶点的格点 $q$ 和一个顶点 $v_j$，使得用 $q$ 替换 $v_j$ 后，所得单纯形仍为四维，其格点恰为五个顶点和 $x$，且 $x$ 位于所得单纯形的相对内部？

## 中文假设

$n$ 的分拆用满足 $\sum_{s=1}^{n} s p_s=n$ 的重数向量 $p\in\mathbb{Z}_{\ge 0}^{n}$ 表示。凸性指标是用 $n$ 的其他互不相同的分拆，以严格为正的实权重作凸组合表示该分拆时所需的最少项数。$t_{21}$ 型指五个权重在重排后等于 $\frac{1}{21}(7,5,4,4,1)$。格点取自 $\mathbb{Z}^n$。额外边界格点的数量不限。替换点的候选范围是起始单纯形相对边界上异于所有顶点的格点。

## 中文来源说明

题面出自 Trureturing 团队《二十一型普遍一步洁净化的反例》的问题与范围差异两节，以及范围核对表首行。配套 Blueprint 的第一点一定义及其说明给出精确量词。问题源于 Vladimir A. Shlyk 在《整数分拆多面体的顶点增长率及其非顶点结构》第三章第四节第十一至十二页关于顶点替换的讨论，见 2026 年 arXiv 第一版。 Shlyk 提到三维面的重心处有一个边界点，并指出这项约化仍未获证明。

## Mathematical value

Tests whether a single vertex replacement suffices to produce a clean simplex for every eligible starting simplex of coefficient type twenty-one.

## 中文价值说明

检验对每个符合条件的二十一型起始单纯形，一次顶点替换是否足以得到洁净单纯形。
