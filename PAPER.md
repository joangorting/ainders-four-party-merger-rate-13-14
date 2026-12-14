# Four-party tensors indistinguishable under every proper grouping have limiting asymptotic conversion rate \(13/14\)

**Ainders Math Lab** — Anders Houlberg, with Joan, Astra, Anton & Gemini (`ainders.dk`)  
**Version 1.1.0 — 14 December 2026**

## Abstract

We construct two explicit families of four-party tensors. Over \(\mathbb C\), their associated pure states have identical complete Schmidt spectra across every bipartition. Over every field, the tensors become exactly equivalent by local basis permutations whenever any two parties are merged. Nevertheless, with the four parties kept separate, neither tensor can be converted into the other at unit asymptotic restriction rate.

With fixed party labels, the two directional conversion rates over every field converge to \(13/14\). In fact, for every integer \(q\geq2\), both rates lie strictly between \(13/14\) and \(1\), and their excess above \(13/14\) is of order \(1/\log q\). A symmetry-breaking construction retains these properties while eliminating equivalence under every permutation of the four parties.

The proof combines the geometry of Strassen's asymptotic spectrum with a four-point inequality for perfect matchings in CAT(0) spaces. A Euclidean \(3\times4\) rectangle supplies the asymptotically optimal obstruction. An additional finite-dimensional inequality controls the direct-sum contributions uniformly over the entire spectrum.

Over the complex numbers, we also prove that the ordinary vanishing-error asymptotic LOCC conversion rates of these same pairs equal one in both directions. While exact SLOCC rates can already fall below approximate LOCC rates for bipartite states, here this shows that the four-party obstruction lives entirely in atypical summand blocks and disappears once vanishing error is permitted.

---

## 1. Introduction

Consider four parties \(A,B,C,D\) sharing a pure quantum state. Suppose that two candidate states become locally unitarily equivalent whenever any two parties are allowed to cooperate as a single party.

Must the original states be asymptotically interconvertible at unit rate?

For exact transformations by local linear maps, we give a negative answer and determine the sharp limiting rate of an explicit construction.

The construction uses three perfect matchings of four vertices. Its essential feature is that merging any two vertices destroys the distinction between two of the matching types. We exploit this symmetry through two cyclically oriented direct sums.

The obstruction arises from the simultaneous evaluation of all three matching types by a single spectral point. The recently developed Euclidean geometry of the asymptotic spectrum makes such evaluations available. Its curvature theorem also constrains every possible spectral point sufficiently strongly to establish a matching lower bound.

Our two principal mathematical inputs are the Euclidean prices theorem and curvature theorem of OpenAI's November 24, 2026 preprint, [*Euclidean geometry in the asymptotic spectrum of tensors*](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors-November-24-2026/paper.pdf).

Throughout, we use the source version at commit

```text
0a7d702ba75db81ba09de7600adeefcd637588c1
```

The conclusions below are mathematical consequences of the cited theorems. We do not assume any classification of four-party spectral points.

## 2. Definitions and main results

### 2.1. Tensors and restrictions

Fix an arbitrary field \(k\) and the labeled party set

\[
J=\{A,B,C,D\}.
\]

A four-tensor is an element of

\[
V_A\otimes V_B\otimes V_C\otimes V_D
\]

with all spaces finite-dimensional over \(k\).

Write

\[
S\geq T
\]

when there exist linear maps at the four individual parties whose tensor product maps \(S\) to \(T\). We call this a restriction.

Products of tensors always group corresponding local spaces together. We abbreviate the resulting product by juxtaposition and write \(T^n\) for the \(n\)-fold product.

The direct sum \(S\oplus T\) uses the direct sum of the local spaces at **every** party. In particular, its summands occupy locally distinguishable blocks.

The four-party diagonal tensor of dimension \(r\) is

\[
\Delta(r)=\sum_{j=1}^{r}e_j^{\otimes4}.
\]

The product \(\Delta(r)T\) is equivalent by local coordinate changes to the direct sum of \(r\) copies of \(T\).

For distinct parties \(i,j\), define the wire

\[
E_{ij}(q)=\sum_{\ell=1}^{q}e_\ell^{(i)}\otimes e_\ell^{(j)}
\]

with one-dimensional factors at the other parties.

Over \(\mathbb C\), its normalized version is a maximally entangled pair of local dimension \(q\). For coincident endpoints, \(E_{ii}(q)\) denotes the same sum with both factors grouped at \(i\), a nonzero local vector.

### 2.2. Conversion rates

Define the exact asymptotic restriction rate, in output copies per input copy, by

\[
R_k(S\to T)
=
\sup\left\{
\frac mn:
n\geq1,\ m\geq0,\ S^n\geq T^m
\right\}.
\tag{2.1}
\]

Here \(m,n\) are integers.

For the tensors considered below, this definition agrees with the rate obtained through Strassen's asymptotic preorder. We prove that assertion in Section 5.

Over \(\mathbb C\), restriction of nonzero pure-state tensors is equivalent to exact stochastic LOCC conversion with positive success probability. The success probability may depend on the block length, with no prescribed lower bound.

Indeed, a product of local maps realizing a restriction can be rescaled to a product of valid local measurement operators. Conversely, a successful branch of an LOCC protocol gives a product of local linear maps. When the successful output is pure, every nonzero refined successful branch has output proportional to the same target vector.

Our rate convention therefore describes exact asymptotic SLOCC.

### 2.3. The construction

For an integer \(q\geq2\), put

\[
\begin{aligned}
X&=E_{AB}(q)E_{CD}(q),\\
Y&=E_{AD}(q)E_{BC}(q),\\
Z&=E_{AC}(q)E_{BD}(q).
\end{aligned}
\tag{2.2}
\]

Define

\[
\boxed{
U_q=X^2Y\oplus Y^2Z\oplus Z^2X
}
\tag{2.3}
\]

and

\[
\boxed{
V_q=XY^2\oplus YZ^2\oplus ZX^2.
}
\tag{2.4}
\]

Every block contains exactly six dimension-\(q\) wires, three incident to each party.

Consequently, both tensors have local dimensions

\[
(3q^3,3q^3,3q^3,3q^3).
\]

In particular, the first member of the family, at \(q=2\), has local dimension \(24\).

For the symmetry-breaking construction, define

\[
C_{\mathrm{asym}}
=
E_{AB}(2)E_{BC}(3)E_{CD}(5)
\tag{2.5}
\]

and

\[
U'_q=U_qC_{\mathrm{asym}},
\qquad
V'_q=V_qC_{\mathrm{asym}}.
\tag{2.6}
\]

The four local dimensions of either primed tensor are

\[
3q^3(2,6,15,5).
\tag{2.7}
\]

Whenever we discuss quantum states, the associated vectors are normalized in the standard Hermitian inner product.

### Theorem 2.1. Main result

For every integer \(q\geq2\), the tensors defined above satisfy the following properties.

1. Over \(\mathbb C\), the states associated with \(U_q,V_q\) have identical complete Schmidt spectra across all seven bipartitions. The same holds for \(U'_q,V'_q\).

2. Under each of the six possible mergers of two parties, the corresponding pair becomes equivalent by three local basis permutations. These equivalences hold over every field.

3. For every field \(k\), all four rates

   \[
   \begin{aligned}
   &R_k(U_q\to V_q),&&R_k(V_q\to U_q),\\
   &R_k(U'_q\to V'_q),&&R_k(V'_q\to U'_q)
   \end{aligned}
   \]

   satisfy

   \[
   \boxed{\frac{13}{14}<R_k<1.}
   \tag{2.8}
   \]

4. With the party labels fixed, all four rates satisfy

   \[
   \boxed{
   R_k=\frac{13}{14}
   +\Theta\!\left(\frac1{\log q}\right)
   }
   \tag{2.9}
   \]

   as \(q\to\infty\), uniformly in the field.

5. For every permutation \(\pi\in S_4\),

   \[
   R_k(U'_q\to\pi V'_q)<1,
   \qquad
   R_k(\pi V'_q\to U'_q)<1.
   \tag{2.10}
   \]

   In particular, no permutation of the parties makes \(U'_q,V'_q\) locally unitarily equivalent or invertibly locally equivalent.

6. Over \(\mathbb C\), the vanishing-error asymptotic LOCC rates of both pairs equal one in both directions.

The distinction between fixed labels and freely chosen relabelings in the large-\(q\) limit is discussed in Section 9.

---

## 3. Equivalence under every proper grouping

### 3.1. Complete Schmidt spectra

For a nonempty proper subset \(S\subset J\), let \(r_S(T)\) denote the Schmidt rank of a pure state across the cut \(S\mid S^c\).

We first record two elementary observations.

#### Lemma 3.1. Schmidt spectrum of a wire product

Let \(T\) be a tensor product of maximally entangled pairs with dimensions \(d_e\), indexed by the edges of a multigraph.

For a cut \(S\mid S^c\), put

\[
D_S=\prod_{e\text{ crossing }S\mid S^c}d_e.
\]

The normalized state associated with \(T\) has exactly \(D_S\) nonzero squared Schmidt coefficients, all equal to \(1/D_S\).

**Proof.**

An edge contained in one side of the cut contributes a normalized local vector. Each crossing edge contributes a maximally entangled state across the cut.

Their product is a maximally entangled state of Schmidt rank equal to the product of the crossing dimensions. ∎

#### Lemma 3.2. Schmidt spectrum of an equally weighted flagged sum

Let

\[
T=T_1\oplus\cdots\oplus T_s
\]

be a locally flagged direct sum over every party, with all summands having equal nonzero norm.

Across any nontrivial bipartition, the squared Schmidt spectrum of the normalized \(T\) is the multiset union of the normalized squared Schmidt spectra of the \(T_i\), each multiplied by \(1/s\).

**Proof.**

Both sides of the cut contain at least one party. The local flags therefore place the summands in mutually orthogonal subspaces on both sides.

The flattening matrix is block diagonal after suitable permutations of its rows and columns. Its singular values are the union of those of the blocks.

Equal norms assign squared weight \(1/s\) to every block. ∎

#### Proposition 3.3. Exact spectra of \(U_q,V_q\)

The squared Schmidt spectra of \(U_q,V_q\) agree on every bipartition.

On any singleton cut, the common nonzero spectrum is

\[
\left\{
\left(\frac1{3q^3}\right)^{[3q^3]}
\right\},
\tag{3.1}
\]

where \(\lambda^{[m]}\) denotes multiplicity \(m\).

On any two-versus-two cut, the common nonzero spectrum is

\[
\boxed{
\left\{
\left(\frac1{3q^2}\right)^{[q^2]},
\left(\frac1{3q^4}\right)^{[q^4]},
\left(\frac1{3q^6}\right)^{[q^6]}
\right\}.
}
\tag{3.2}
\]

**Proof.**

Every block contains six independent wires and has squared norm \(q^6\). Lemma 3.2 applies with \(s=3\).

For a singleton cut, each perfect matching contributes exactly one crossing wire. Each degree-three monomial therefore has three crossing wires.

For a two-versus-two cut, exactly one perfect matching lies entirely within the two sides. Each of the remaining matchings has two crossing wires.

Suppose that the internal matching occurs with exponent \(j\) in a degree-three monomial. The total number of crossing wires is

\[
2(3-j).
\]

In both \(U_q\) and \(V_q\), every matching occurs with multiplicities \(0,1,2\), once each among the three blocks.

The crossing counts are consequently \(6,4,2\), once each.

Lemmas 3.1 and 3.2 give the formulas.

The local dimensions agree, so the zero singular-value multiplicities agree as well. ∎

For clarity, the complete crossing-count calculation is

| Bipartition | Crossing counts in \(U_q\) | Crossing counts in \(V_q\) |
|---|---:|---:|
| \(A\mid BCD\) | \(3,3,3\) | \(3,3,3\) |
| \(B\mid ACD\) | \(3,3,3\) | \(3,3,3\) |
| \(C\mid ABD\) | \(3,3,3\) | \(3,3,3\) |
| \(D\mid ABC\) | \(3,3,3\) | \(3,3,3\) |
| \(AB\mid CD\) | \(2,4,6\) | \(2,4,6\) |
| \(AC\mid BD\) | \(2,4,6\) | \(2,4,6\) |
| \(AD\mid BC\) | \(2,4,6\) | \(2,4,6\) |

Entries are sorted within each row.

#### Corollary 3.4. Exact spectra of the primed pair

For the chain \(C_{\mathrm{asym}}\), define \(h_S\) as the product of its crossing-edge dimensions.

Its values are

| Bipartition | \(h_S\) |
|---|---:|
| \(A\mid BCD\) | \(2\) |
| \(B\mid ACD\) | \(6\) |
| \(C\mid ABD\) | \(15\) |
| \(D\mid ABC\) | \(5\) |
| \(AB\mid CD\) | \(3\) |
| \(AC\mid BD\) | \(30\) |
| \(AD\mid BC\) | \(10\) |

For each cut, obtain the common squared Schmidt spectrum of \(U'_q,V'_q\) by replacing every term

\[
\lambda^{[m]}
\]

in Proposition 3.3 by

\[
(\lambda/h_S)^{[mh_S]}.
\tag{3.3}
\]

**Proof.**

The chain has a flat squared Schmidt spectrum of rank \(h_S\). Schmidt coefficients multiply under tensor products. ∎

Thus all bipartite Rényi entropies, including the min-entropy, von Neumann entropy and logarithmic Schmidt rank, agree for each pair.

### 3.2. Exact equivalence after every merger

The following argument proves a stronger statement than equality of bipartite spectra.

#### Proposition 3.5. Local basis permutations after merging any pair

Let \(i,j\) be any distinct elements of \(J\). After grouping \(i,j\) into one party, \(U_q\) and \(V_q\) are equivalent by local basis permutations of the three resulting parties.

The same holds for \(U'_q,V'_q\).

**Proof.**

The permutation group \(S_4\) acts on the three perfect matchings \(X,Y,Z\).

A transposition of two party labels fixes the matching containing the transposed pair and exchanges the other two matchings.

The six possibilities are

| Merged pair | Fixed matching | Exchanged matchings |
|---|---|---|
| \(AB\) | \(X\) | \(Y,Z\) |
| \(CD\) | \(X\) | \(Y,Z\) |
| \(AD\) | \(Y\) | \(X,Z\) |
| \(BC\) | \(Y\) | \(X,Z\) |
| \(AC\) | \(Z\) | \(X,Y\) |
| \(BD\) | \(Z\) | \(X,Y\) |

Every transposition of \(X,Y,Z\) transforms the formal direct sum

\[
X^2Y\oplus Y^2Z\oplus Z^2X
\]

into

\[
XY^2\oplus YZ^2\oplus ZX^2
\]

up to reordering the three summands and commuting tensor factors.

For example, exchanging \(Y,Z\) gives

\[
X^2Z\oplus Z^2Y\oplus Y^2X,
\]

whose summands are precisely those of \(V_q\).

After merging \(i,j\), the transposition of their original local spaces is a permutation of the basis of the merged space. It is an allowed local operation.

Reordering tensor factors within a party and reordering the three summand flags are also local basis permutations. If the merged space contains unused off-diagonal flag sectors, the permutation on the occupied sectors extends arbitrarily to a basis permutation of the whole space.

This proves the assertion for \(U_q,V_q\).

For the primed pair, apply the same three local permutations to the unprimed registers and the identity to all chain registers. In particular, the two original parties' chain registers need not be exchanged.

The resulting maps are again local basis permutations. ∎

#### Corollary 3.6. All proper groupings

Under every partition of \(J\) into fewer than four nonempty blocks, the corresponding tensors in either pair are locally equivalent by basis permutations.

**Proof.**

Every proper grouping can be obtained by first merging some pair and then performing further mergers.

Tensor products of local basis permutations remain basis permutations after grouping. ∎

The equivalences may depend on the chosen grouping. No simultaneous choice of four individual local maps is asserted.

### 3.3. Why the degree-three alternating construction arises

The direct-sum construction admits a useful algebraic characterization.

#### Proposition 3.7. Minimal degree within the homogeneous matching construction

Consider two locally flagged sums of monomials in \(X,Y,Z\), all of the same total degree \(d\), with nonnegative integer multiplicities.

Suppose the two sums have the same number of blocks and identical Schmidt spectra across all three two-versus-two cuts.

Let \(P,Q\in\mathbb Z[x,y,z]\) denote their multiplicity polynomials. Then

\[
(x-y)(y-z)(z-x)\mid P-Q.
\tag{3.4}
\]

In particular, \(d\geq3\) is necessary for two distinct multiplicity polynomials. At degree three, after canceling common monomials, the smallest nonzero example is the pair in (2.3)–(2.4), up to exchange and relabeling.

**Proof.**

For the cut whose internal matching is \(X\), a block with exponent \(i\) of \(X\) has \(2(d-i)\) crossing wires.

Distinct values of \(i\) give distinct nonzero squared Schmidt coefficients because \(q>1\) and all blocks have equal weight.

The spectrum therefore determines the number of blocks with each exponent \(i\). Hence

\[
P(x,1,1)=Q(x,1,1).
\]

By homogeneity,

\[
P(x,y,y)=Q(x,y,y).
\]

Thus \(y-z\) divides \(P-Q\).

The other two cuts similarly give divisibility by \(z-x\) and \(x-y\). These three linear polynomials are pairwise nonassociate prime elements of \(\mathbb Z[x,y,z]\), proving (3.4).

At degree three, the quotient is an integer constant. Expanding the alternating product gives three positive and three negative monomials, each with coefficient of absolute value one. ∎

The minimality statement is restricted to this specified construction class.

---

## 4. Spectral points and their wire geometry

### 4.1. The asymptotic spectrum

Let \(\mathcal S_{k,J}\) be the semiring of finite-dimensional \(J\)-tensors over \(k\), considered up to mutual restriction, with addition given by local direct sum and multiplication given by grouped tensor product.

A spectral point is a map

\[
F:\mathcal S_{k,J}\longrightarrow\mathbb R_{\geq0}
\]

satisfying

\[
F(0)=0,\qquad F(1)=1,
\]

\[
F(S\oplus T)=F(S)+F(T),
\]

\[
F(ST)=F(S)F(T),
\]

and

\[
S\geq T\implies F(S)\geq F(T).
\]

Write \(\mathcal X_{k,J}\) for the set of all such maps.

Every nonzero tensor \(T\) satisfies

\[
1\leq F(T)\leq\operatorname{rank}(T).
\tag{4.1}
\]

The lower bound follows by extracting a nonzero coefficient through local linear functionals. The upper bound follows from a rank decomposition.

In particular, logarithms of spectral values are defined for every nonzero tensor considered here.

The set \(\mathcal X_{k,J}\) is nonempty because flattening ranks are spectral points. It is compact in the topology of pointwise convergence, as its defining axioms are closed conditions in a product of compact intervals.

### 4.2. Wire prices

For \(F\in\mathcal X_{k,J}\), define

\[
d_F(i,j)=\log_2F(E_{ij}(2)),
\qquad
d_F(i,i)=0.
\tag{4.2}
\]

We omit the subscript \(F\) when the choice is understood.

#### Lemma 4.1. Wire formula and normalization

For every spectral point \(F\), every pair of parties \(i,j\), and every positive integer \(q\),

\[
F(E_{ij}(q))=q^{d(i,j)}.
\tag{4.3}
\]

Furthermore, \(d\) is a pseudometric satisfying

\[
0\leq d(i,j)\leq1.
\tag{4.4}
\]

**Proof.**

The product of two wires of dimensions \(r,s\) between the same endpoints is equivalent to a wire of dimension \(rs\).

Wire dimension is monotone under restriction.

Let

\[
m_n=\lfloor n\log_2q\rfloor.
\]

Then

\[
E_{ij}(2^{m_n})
\leq E_{ij}(q^n)
\leq E_{ij}(2^{m_n+1}).
\]

Taking spectral values, logarithms and dividing by \(n\) gives (4.3) as \(n\to\infty\).

The rank bound (4.1) applied to a binary wire gives (4.4).

The triangle inequality follows because the product of wires \(E_{ij}(2)E_{j\ell}(2)\) restricts to \(E_{i\ell}(2)\) by contracting the two labels at \(j\) against the equality pairing.

Symmetry and the diagonal condition are immediate. ∎

Distinct parties may have distance zero. Flattening spectral points provide familiar examples.

The relevant matching lengths, before sorting, are

\[
\begin{aligned}
\alpha&=d(A,B)+d(C,D),\\
\beta&=d(A,D)+d(B,C),\\
\gamma&=d(A,C)+d(B,D).
\end{aligned}
\tag{4.5}
\]

Write their nondecreasing rearrangement as

\[
0\leq a\leq b\leq c.
\tag{4.6}
\]

By multiplicativity,

\[
F(X)=q^\alpha,\qquad
F(Y)=q^\beta,\qquad
F(Z)=q^\gamma.
\tag{4.7}
\]

#### Lemma 4.2. Uniform nondegeneracy

For every spectral point on the four-party tensor semiring,

\[
a+b+c\geq2,
\qquad
\frac23\leq c\leq2.
\tag{4.8}
\]

**Proof.**

For each party \(i\), the product of the three binary wires incident to \(i\) restricts to \(\Delta(2)\).

At \(i\), retain the common label when all three labels agree and send all other basis elements to zero.

Consequently,

\[
\sum_{j\neq i}d(i,j)
\geq\log_2 F(\Delta(2))=1.
\]

Summing these four inequalities counts every edge twice, giving

\[
2(a+b+c)\geq4.
\]

The largest of three numbers with sum at least two is at least \(2/3\). The upper bound follows from (4.4). ∎

Thus the proposed difficulty involving \(c\to0^+\) cannot occur for normalized spectral points on the full four-party semiring.

We will nevertheless establish a finite-\(q\) inequality that does not require this lower bound on \(c\).

### 4.3. Applicability of the curvature theorem

The relevant source files in the pinned preprint are

- [`prices.tex`, lines 1–116](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors-November-24-2026/build/prices.tex#L1-L116), containing the spectral-point definitions, placement arguments and normalization on subsets.
- [`prices.tex`, lines 584–607](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors-November-24-2026/build/prices.tex#L584-L607), containing the geodesic extension result.
- [`curvature.tex`, lines 176–179](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors-November-24-2026/build/curvature.tex#L176-L179), containing Theorem 4.3, labeled `thm:geometry`.

We use their consequence in the following form.

#### Theorem 4.3. Spectral curvature input

For any field \(k\) and any spectral point \(F\) on the full semiring of tensors on a finite set of at least two parties, the metric quotient of its wire pseudometric embeds isometrically into a CAT(0) space.

**Justification of applicability.**

The source begins with an arbitrary field and an arbitrary spectral point on a fixed finite set of parties.

The placement of tensors on smaller sets is obtained by inserting trivial factors at unused sites. Write \(G\) for the resulting evaluation on a subset \(S\), and set

\[
e=\log_2 G(\Delta_S(2)).
\]

When \(e>0\), the normalized evaluation \(G^{1/e}\) is a spectral point on \(S\).

The only non-immediate issue is additivity, because a direct sum on \(S\) does not separate blocks at the unused parties. The source establishes additivity by grouping the terms of a large tensor power according to their multiplicities.

More explicitly, for nonzero \(P,Q\) on \(S\), the type-\(j\) block of \((P\oplus Q)^n\) has \(G\)-value

\[
\binom nj^eG(P)^jG(Q)^{n-j}.
\]

Each block is a restriction of the whole tensor. The whole tensor is an ordinary sum of the \(n+1\) types and is therefore a restriction of their fully flagged direct sum.

It follows that \(G(P\oplus Q)^n\) lies between the largest displayed block value and \(n+1\) times that value.

Taking \(1/(en)\)-th powers and applying the binomial theorem gives

\[
G(P\oplus Q)^{1/e}
=
G(P)^{1/e}+G(Q)^{1/e}.
\]

If \(e=0\), the rank bound on the subset forces every nonzero tensor placed there to have \(G\)-value one.

Moving a tensor index between sites at distance zero preserves its price, by supplying a wire of the appropriate dimension in either direction. The quotient by zero distances therefore preserves the original prices and satisfies the spectral-space axioms.

The geodesic extension theorem then embeds this spectral space into a complete geodesic spectral space, and the curvature theorem makes the latter CAT(0).

This argument requires neither algebraic closure nor a restriction on characteristic. ∎

In particular, the curvature conclusion applies to **every** spectral point needed for Strassen duality in this paper.

---

## 5. Spectral duality and the exact conversion rate

We require care concerning the distinction between asymptotic restriction and ordinary restriction of tensor powers.

### Theorem 5.1. Strassen duality

For tensors \(S,T\) over a fixed field and a fixed finite set of at least two parties, the following are equivalent.

1. There exist positive integers \(h_n\) with \(\log h_n=o(n)\) such that

   \[
   \Delta(h_n)S^n\geq T^n
   \]

   for every \(n\).

2. For every spectral point \(F\),

   \[
   F(S)\geq F(T).
   \]

This is Strassen's asymptotic spectrum theorem. We use the semiring formulation of Wigderson and Zuiddam, [*Asymptotic spectra: theory, applications, and extensions*, Definition 3.1 and Theorem 3.22](https://www.math.ias.edu/~avi/PUBLICATIONS/Wigderson_Zuiddam_Final_2025.pdf#page=39).

Apply the cited formulation to nonzero tensors. Restriction is compatible with direct sums and products, flattening ranks order the diagonal tensors by their dimensions, and each nonzero tensor lies between \(1\) and its rank. The spectral points extend by \(F(0)=0\), and the cases with a zero tensor follow directly. An arbitrary positive overhead \(h_n\) can be rounded up to \(2^{\lceil\log_2 h_n\rceil}\) without changing the subexponential growth condition.

### Proposition 5.2. Rate formula for the present construction

Suppose \(S,T\) are nonzero tensors such that

\[
S\geq\Delta(2),
\qquad
T\geq\Delta(2).
\]

Then

\[
\boxed{
R_k(S\to T)
=
\min_{F\in\mathcal X_{k,J}}
\frac{\log F(S)}{\log F(T)}.
}
\tag{5.1}
\]

The logarithm can be taken in any fixed base greater than one.

**Proof.**

Suppose \(S^n\geq T^m\). For any spectral point,

\[
F(S)^n\geq F(T)^m.
\]

As \(F(T)\geq2\), taking logarithms yields

\[
\frac mn\leq\frac{\log F(S)}{\log F(T)}.
\]

This proves the upper bound.

For the converse, let

\[
\rho=
\inf_F\frac{\log F(S)}{\log F(T)}
\]

and choose positive integers \(p,r\) with \(p/r<\rho\).

Then

\[
F(S^r)>F(T^p)
\]

for every spectral point.

By Theorem 5.1, there exist \(h_n\) with \(\log h_n=o(n)\) such that

\[
\Delta(h_n)S^{rn}\geq T^{pn}.
\]

Since \(S\geq\Delta(2)\),

\[
S^{\lceil\log_2 h_n\rceil}
\geq
\Delta(2^{\lceil\log_2 h_n\rceil})
\geq\Delta(h_n).
\]

Consequently,

\[
S^{rn+\lceil\log_2h_n\rceil}\geq T^{pn}.
\]

The achieved rate tends to \(p/r\).

Taking rational numbers \(p/r\) arbitrarily close to \(\rho\) proves the reverse inequality.

The infimum is attained because the spectrum is compact and the denominator is bounded away from zero. ∎

Every tensor in our construction restricts to \(\Delta(3)\). Indeed, within each of the three summands, choose one nonzero coordinate and use local maps to retain its flag and discard the remaining coordinates.

For the primed tensors, additionally restrict the chain to the scalar tensor \(1\).

Thus Proposition 5.2 applies to all four directed rates.

This also resolves the operational issue concerning the subexponential diagonal overhead in Strassen duality. It can be supplied by \(o(n)\) additional input copies.

---

## 6. A universal matching inequality in nonpositive curvature

We now prove the geometric inequality responsible for the constant \(13/14\).

### Theorem 6.1. CAT(0) matching inequality

Let \(A,B,C,D\) be any four points of a CAT(0) space, allowing repetitions. Form the three matching lengths

\[
\begin{aligned}
a_0&=d(A,B)+d(C,D),\\
b_0&=d(A,D)+d(B,C),\\
c_0&=d(A,C)+d(B,D).
\end{aligned}
\]

Then

\[
\boxed{
c_0^2\leq a_0^2+b_0^2.
}
\tag{6.1}
\]

The analogous inequalities hold for the other two choices of the distinguished matching.

Consequently, for the nondecreasing rearrangement \(a\leq b\leq c\),

\[
\boxed{c^2\leq a^2+b^2.}
\tag{6.2}
\]

We give the complete proof, including a direct derivation of Ptolemy's inequality from the CAT(0) squared-distance inequality.

### 6.1. The quadrilateral inequality

Write

\[
\begin{aligned}
x&=d(A,B),& y&=d(B,C),\\
z&=d(C,D),& w&=d(D,A),\\
e&=d(A,C),& f&=d(B,D).
\end{aligned}
\]

If \(m\) is the midpoint of \(A,C\), the CAT(0) midpoint inequality gives

\[
d(B,m)^2
\leq
\frac{x^2+y^2}{2}-\frac{e^2}{4},
\]

and

\[
d(D,m)^2
\leq
\frac{w^2+z^2}{2}-\frac{e^2}{4}.
\]

By the triangle inequality and \((u+v)^2\leq2u^2+2v^2\),

\[
f^2
\leq
2d(B,m)^2+2d(D,m)^2.
\]

Combining these estimates gives

\[
\boxed{
e^2+f^2\leq x^2+y^2+z^2+w^2.
}
\tag{6.3}
\]

This is also the four-point consequence established in the pinned [`curvature.tex`, lines 214–229](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors-November-24-2026/build/curvature.tex#L214-L229).

### 6.2. Ptolemy's inequality

The Ptolemy property of CAT(0) spaces is classical. See Foertsch, Lytchak and Schroeder, [*Non-positive curvature and the Ptolemy inequality*, Theorem 1.3](https://arxiv.org/abs/0705.1042). Zhou applies this property to wire metrics and uses negative type on subsets of at most six sites. See [*Asymptotic Spectral Geometry and the Complexity of Tensors*, Definition 2.47 and Lemma 2.48](https://arxiv.org/html/2611.38525v3) (v3, December 7, 2026).

For completeness, we derive the required direction.

#### Lemma 6.2. Ptolemy inequality

With the preceding notation,

\[
\boxed{ef\leq xz+yw.}
\tag{6.4}
\]

**Proof.**

If \(e=0\) or \(f=0\), the result is immediate.

If one of \(x,y,z,w\) vanishes, two adjacent points coincide, and substitution gives equality.

We may therefore suppose that all six distances are positive.

For \(0<t,s<1\), let

\[
P=[A,C]_t,\qquad Q=[B,D]_s
\]

denote the corresponding constant-speed geodesic interpolations.

The CAT(0) squared-distance inequality is

\[
d(Z,[L,R]_u)^2
\leq
(1-u)d(Z,L)^2+ud(Z,R)^2
-u(1-u)d(L,R)^2.
\tag{6.5}
\]

First apply it to \(P\) relative to \(Q\), and then to each of \(B,D\) relative to \(P\). Since \(d(P,Q)^2\geq0\), we obtain

\[
\begin{aligned}
t(1-t)e^2+s(1-s)f^2
\leq{}&
(1-t)(1-s)x^2\\
&+t(1-s)y^2\\
&+tsz^2\\
&+(1-t)sw^2.
\end{aligned}
\tag{6.6}
\]

Divide by

\[
\sqrt{t(1-t)s(1-s)}.
\]

By the arithmetic-geometric mean inequality, the resulting left-hand side is at least \(2ef\).

Set

\[
u=\sqrt{\frac{1-t}{t}},
\qquad
v=\sqrt{\frac{1-s}{s}}.
\]

Every positive pair \(u,v\) arises from some \(t,s\in(0,1)\). Therefore

\[
2ef
\leq
uvx^2+\frac vu y^2+\frac1{uv}z^2+\frac uv w^2.
\tag{6.7}
\]

Choose \(u,v>0\) satisfying

\[
uv=\frac zx,
\qquad
\frac vu=\frac wy.
\]

These equations have a positive solution,

\[
u=\sqrt{\frac{zy}{xw}},
\qquad
v=\sqrt{\frac{zw}{xy}}.
\]

Substitution into (6.7) gives

\[
2ef\leq2xz+2yw.
\]

Dividing by two completes the proof. ∎

### 6.3. Proof of the matching inequality

**Proof of Theorem 6.1.**

Adding twice (6.4) to (6.3) yields

\[
\begin{aligned}
(e+f)^2
&=e^2+f^2+2ef\\
&\leq x^2+y^2+z^2+w^2+2xz+2yw\\
&=(x+z)^2+(y+w)^2.
\end{aligned}
\]

This is (6.1).

Relabeling the four points gives the corresponding inequality for each other matching, proving (6.2). ∎

#### Corollary 6.3. Universal spectral matching inequality

For every field \(k\) and every spectral point \(F\in\mathcal X_{k,J}\), the sorted matching lengths defined by (4.5)–(4.6) satisfy

\[
\boxed{
0\leq a\leq b\leq c,\qquad
c^2\leq a^2+b^2.
}
\tag{6.8}
\]

**Proof.**

Apply Theorem 6.1 to the images of the four parties in the CAT(0) embedding supplied by Theorem 4.3.

The metric quotient can identify some of these points. The proof of Theorem 6.1 explicitly allows coincident points. ∎

### 6.4. Sharpness of the geometric domain

The matching inequality is exact at the level of possible ratios of matching lengths.

#### Proposition 6.4. Euclidean realization of matching ratios

Let

\[
0<a\leq b\leq c,\qquad c^2\leq a^2+b^2.
\]

There is a Euclidean four-point configuration whose matching lengths are proportional to \(a,b,c\).

Consequently, over every field there exists a spectral point whose matching lengths have ratios \(a:b:c\).

**Proof.**

Set

\[
\begin{aligned}
u^2&=\frac{b^2+c^2-a^2}{2},\\
v^2&=\frac{a^2+c^2-b^2}{2},\\
w^2&=\frac{a^2+b^2-c^2}{2}.
\end{aligned}
\]

All three quantities are nonnegative.

In \(\mathbb R^3\), take

\[
A=(0,0,0),\quad B=(0,v,w),
\]

\[
C=(u,v,0),\quad D=(u,0,w).
\]

Then

\[
AB=CD=a,\quad
AD=BC=b,\quad
AC=BD=c.
\]

The matching lengths are \(2a,2b,2c\).

OpenAI's Euclidean prices theorem, [Theorem 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors-November-24-2026/build/intro.tex#L39-L57), divides all six distances by the same positive normalized mean width when passing to its spectral point.

The matching ratios are preserved. ∎

In particular, the geometric relaxation used below does not introduce unattainable positive matching ratios.

---

## 7. The universal lower bound

### 7.1. Reduction to two exponential sums

Fix a spectral point \(F\) and write its matching lengths in nondecreasing order,

\[
a\leq b\leq c.
\]

Define

\[
P=q^{2a+b}+q^{2b+c}+q^{2c+a},
\tag{7.1}
\]

\[
Q=q^{a+2b}+q^{b+2c}+q^{c+2a}.
\tag{7.2}
\]

Because sorting the three matchings either preserves or reverses their cyclic orientation,

\[
\{F(U_q),F(V_q)\}=\{P,Q\}
\tag{7.3}
\]

as multisets.

For

\[
x=q^a,\qquad y=q^b,\qquad z=q^c,
\]

we have the exact factorization

\[
Q-P=(x-y)(y-z)(z-x).
\tag{7.4}
\]

Since \(x\leq y\leq z\),

\[
P\leq Q.
\tag{7.5}
\]

Equality holds exactly when at least two matching prices agree.

### 7.2. The sharp leading-exponent inequality

Let

\[
M=\max(2a+b,2b+c,2c+a)
=\max(2b+c,2c+a)
\]

and

\[
N=\max(a+2b,b+2c,c+2a)=b+2c.
\]

#### Lemma 7.1. Sharp exponent ratio

If

\[
0\leq a\leq b\leq c,\qquad
c^2\leq a^2+b^2,\qquad c>0,
\]

then

\[
\boxed{
\frac{M}{N}\geq\frac{13}{14}.
}
\tag{7.6}
\]

Equality holds precisely when

\[
a:b:c=3:4:5.
\tag{7.7}
\]

**Proof.**

By homogeneity, normalize \(c=1\).

The hypotheses imply

\[
\frac1{\sqrt2}\leq b\leq1,
\qquad
a\geq\sqrt{1-b^2}.
\]

There are two cases.

If \(b\geq4/5\), then

\[
\frac MN
\geq
\frac{2b+1}{2+b}.
\]

The right-hand side is strictly increasing in \(b\), since its derivative is \(3/(2+b)^2\). Hence

\[
\frac MN
\geq
\frac{2(4/5)+1}{2+4/5}
=\frac{13}{14}.
\]

If \(b\leq4/5\), then \(a\geq3/5\), so

\[
\frac MN
\geq
\frac{2+a}{2+b}
\geq
\frac{2+3/5}{2+4/5}
=\frac{13}{14}.
\]

Equality requires \(b=4/5\). At that value, the inequality \(a\geq3/5\) and the upper constraint \(M\leq13N/14\) together force \(a=3/5\).

Conversely, those values give

\[
M=\frac{13}{5},
\qquad
N=\frac{14}{5}.
\]

This proves both the bound and its equality statement. ∎

**Remark (Why CAT(0) curvature strictly improves the bound from \(7/8\) to \(13/14\)).** In an arbitrary metric space without nonpositive curvature, summing the four triangle inequalities \(d(A,C)\leq d(A,B)+d(B,C)\), \(d(A,C)\leq d(A,D)+d(D,C)\), \(d(B,D)\leq d(B,A)+d(A,D)\), and \(d(B,D)\leq d(B,C)+d(C,D)\) yields only the matching triangle inequality \(c\leq a+b\). Under \(0\leq a\leq b\leq c\leq a+b\) with \(c=1\), splitting at \(b=2/3\) gives \(M/N\geq(2b+1)/(2+b)\geq 7/8\) for \(b\geq 2/3\) and \(M/N\geq(3-b)/(2+b)\geq 7/8\) for \(b\leq 2/3\), with equality at \(a:b:c=1:2:3\) (realized by a four-cycle graph metric with edge lengths \(1/2,1,1/2,1\)). Nonpositive curvature (\(c^2\leq a^2+b^2\)) strictly raises this universal floor from \(7/8=0.875\) to the sharp Euclidean optimum \(13/14\approx 0.92857\).

The leading-exponent argument already gives a uniform asymptotic lower bound using Lemma 4.2. We next strengthen it to a strict inequality at every finite \(q\).

### 7.3. A finite-\(q\) comparison without logarithmic loss

Put

\[
r=\frac{13}{14}.
\]

We use an elementary form of weak majorization.

#### Lemma 7.2. Exponential sums under weak majorization

Suppose that the real vectors \(p,v\in\mathbb R^3\), written in nonincreasing order, satisfy

\[
\sum_{i=1}^{j}p_i
\geq
\sum_{i=1}^{j}v_i
\qquad(j=1,2,3).
\tag{7.8}
\]

Then for every \(q>1\),

\[
\sum_{i=1}^{3}q^{p_i}
\geq
\sum_{i=1}^{3}q^{v_i}.
\tag{7.9}
\]

**Proof.**

Convexity of \(f(t)=q^t\) gives

\[
f(p_i)-f(v_i)\geq f'(v_i)(p_i-v_i).
\]

Set

\[
D_j=\sum_{i=1}^{j}(p_i-v_i).
\]

Summation by parts gives

\[
\begin{aligned}
\sum_{i=1}^{3} f'(v_i)(p_i-v_i)
={}&
\bigl(f'(v_1)-f'(v_2)\bigr)D_1\\
&+\bigl(f'(v_2)-f'(v_3)\bigr)D_2\\
&+f'(v_3)D_3.
\end{aligned}
\]

Every term is nonnegative, proving (7.9). ∎

#### Proposition 7.3. Strict finite-dimensional inequality

Under the hypotheses of Lemma 7.1,

\[
\boxed{P>Q^{13/14}.}
\tag{7.10}
\]

**Proof.**

Consider the exponent multisets

\[
p=\{2a+b,\,2b+c,\,2c+a\},
\]

\[
v=\{a+2b,\,b+2c,\,c+2a\}.
\]

Sort both in nonincreasing order.

Their total sums agree,

\[
\sum_i p_i=\sum_i v_i=3(a+b+c).
\tag{7.11}
\]

Moreover,

\[
\min_i p_i=2a+b.
\]

Every entry of \(v\) is at least \(2a+b\). Consequently,

\[
p_1+p_2\geq v_1+v_2.
\tag{7.12}
\]

By Lemma 7.1,

\[
p_1\geq rv_1.
\]

Since all the exponents are nonnegative, (7.11)–(7.12) show that \(p\) weakly majorizes \(rv\).

Applying Lemma 7.2 yields

\[
P\geq\sum_i q^{rv_i}.
\]

For positive numbers \(t_1,t_2,t_3\) and \(0<r<1\), strict subadditivity of the power \(r\) gives

\[
t_1^r+t_2^r+t_3^r
>
(t_1+t_2+t_3)^r.
\]

Taking \(t_i=q^{v_i}\) proves

\[
P>Q^r.
\]

∎

This resolves the direct-sum issue at finite \(q\). In particular, we have not replaced a three-term sum by its largest summand with uncontrolled error.

### 7.4. A quantitative improvement above \(13/14\)

A stronger inequality gives an explicit lower bound on the distance from the limiting rate.

Define the absolute constant

\[
\boxed{
\Lambda=\frac5{4^{4/5}}>1.
}
\tag{7.13}
\]

#### Theorem 7.4. Uniform finite-\(q\) inequality

For every \(q>1\) and every ordered triple \(0\leq a\leq b\leq c\) satisfying \(c^2\leq a^2+b^2\),

\[
\boxed{
P^{14}\geq\Lambda Q^{13}.
}
\tag{7.14}
\]

**Proof.**

The case \(c=0\) has \(P=Q=3\), and the inequality holds directly.

Assume \(c>0\). Retain the exponent vectors \(p,v\) from Proposition 7.3, arranged in nonincreasing order, and write

\[
N=v_1=b+2c.
\]

First, \(p\) weakly majorizes the vector

\[
v-\frac{N}{14}(1,1,1).
\]

For its first entry, this is precisely Lemma 7.1. For the other partial sums it follows from (7.11)–(7.12).

Lemma 7.2 therefore yields

\[
P\geq q^{-N/14}Q.
\tag{7.15}
\]

For a second bound, define

\[
\begin{aligned}
\delta_1
&=2b+c-\frac{13}{14}N
=\frac{15b-12c}{14},\\
\delta_2
&=2c+a-\frac{13}{14}N
=\frac{14a+2c-13b}{14}.
\end{aligned}
\tag{7.16}
\]

We claim

\[
\max(\delta_1,\delta_2)\geq0,
\qquad
\min(\delta_1,\delta_2)
\geq-4\max(\delta_1,\delta_2).
\tag{7.17}
\]

If \(b\geq4c/5\), then \(\delta_1\geq0\). Moreover,

\[
a\geq\sqrt{c^2-b^2}\geq3(c-b).
\]

The second inequality follows by squaring, since

\[
(c-b)(c+b)\geq9(c-b)^2
\]

is equivalent, when \(b<c\), to \(b\geq4c/5\). At \(b=c\), it is immediate.

Thus

\[
\delta_2
\geq
\frac{44c-55b}{14}
=
-\frac{11}{3}\delta_1.
\]

If \(b\leq4c/5\), then \(\delta_1\leq0\) and \(a\geq3c/5\). Consequently,

\[
\delta_2
\geq
\frac{52c/5-13b}{14}
=
-\frac{13}{15}\delta_1
\geq0.
\]

Both cases imply (7.17).

Put

\[
t=q^{\max(\delta_1,\delta_2)}\geq1.
\]

Using the two corresponding terms of \(P\), we obtain

\[
\frac{P}{q^{13N/14}}
\geq
q^{\delta_1}+q^{\delta_2}
\geq t+t^{-4}.
\]

The minimum of \(t+t^{-4}\) for \(t\geq1\) occurs at \(t=4^{1/5}\) and equals \(\Lambda\).

Hence

\[
P\geq\Lambda q^{13N/14}.
\tag{7.18}
\]

Raise (7.15) to the thirteenth power and multiply by (7.18). The powers of \(q\) cancel, giving

\[
P^{14}
\geq
\Lambda Q^{13}.
\]

∎

#### Corollary 7.5. Explicit finite-\(q\) rate lower bounds

For either direction between \(U_q,V_q\),

\[
\boxed{
R_k\geq
\frac{13}{14}
+
\frac{\log\Lambda}
{14\log(3q^6)}.
}
\tag{7.19}
\]

For either direction between \(U'_q,V'_q\),

\[
\boxed{
R_k\geq
\frac{13}{14}
+
\frac{\log(2\Lambda)}
{14\log(90q^6)}.
}
\tag{7.20}
\]

**Proof.**

Because \(P\leq Q\), Theorem 7.4 implies both directional inequalities

\[
F(U_q)^{14}\geq\Lambda F(V_q)^{13}
\]

and

\[
F(V_q)^{14}\geq\Lambda F(U_q)^{13}.
\]

Every block has rank at most \(q^6\), so

\[
F(U_q),F(V_q)\leq3q^6.
\]

Taking logarithms, dividing by the target logarithm and applying Proposition 5.2 gives (7.19).

For the primed pair, put

\[
g=F(C_{\mathrm{asym}}).
\]

The chain of dimensions \(2,3,5\) restricts to a spanning chain of binary wires, which in turn restricts to \(\Delta(2)\). Also, the chain has rank at most \(30\). Thus

\[
2\leq g\leq30.
\]

Multiplying by the common chain changes the previous spectral inequality to

\[
(gP)^{14}
\geq
\Lambda g(gQ)^{13}
\geq
2\Lambda(gQ)^{13}.
\]

Both primed spectral values are at most \(90q^6\).

Applying Proposition 5.2 again yields (7.20). ∎

These bounds are uniform over all fields and all spectral points.

---

## 8. The sharp upper bound from a Euclidean rectangle

### 8.1. The Euclidean prices theorem

We invoke OpenAI's [Euclidean prices theorem, Theorem 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors-November-24-2026/build/intro.tex#L39-L57).

In the special case required here, it states that any finite set \(S\) of distinct sites in a real Hilbert space, of positive diameter, gives a spectral point over every field satisfying

\[
F_S(E_{ij}(q))
=
q^{\|p_i-p_j\|/W(S)},
\tag{8.1}
\]

where \(W(S)\) denotes the normalized mean width of the convex hull of the sites.

For a planar convex polygon, this normalization gives half its perimeter.

Take the rectangle

```text
 A ───────── 3 ───────── B
 │ ╲                   ╱ │
 │   ╲               ╱   │
 │     ╲           ╱     │
 4       ╲   5   ╱       4
 │       ╱       ╲       │
 │     ╱           ╲     │
 │   ╱               ╲   │
 D ───────── 3 ───────── C
```

with coordinates

\[
A=(0,0),\quad B=(3,0),\quad
C=(3,4),\quad D=(0,4).
\]

The width in a direction making angle \(\theta\) with the horizontal is

\[
3|\cos\theta|+4|\sin\theta|.
\]

Its directional average, normalized so that a segment has its ordinary length, is \(3+4=7\).

Thus

\[
W(S)=7.
\]

The spectral point supplied by Theorem 1.1 satisfies

\[
\boxed{
F(X)=q^{6/7},\quad
F(Y)=q^{8/7},\quad
F(Z)=q^{10/7}.
}
\tag{8.2}
\]

The matching lengths have ratio \(3:4:5\), attaining equality in Lemma 7.1.

### 8.2. Exact spectral evaluations

Substituting (8.2) into the two polynomial expressions gives

\[
\begin{aligned}
F(U_q)
&=q^{20/7}+q^{26/7}+q^{26/7}\\
&=q^{20/7}+2q^{26/7},
\end{aligned}
\tag{8.3}
\]

whereas

\[
\begin{aligned}
F(V_q)
&=q^{22/7}+q^{28/7}+q^{22/7}\\
&=2q^{22/7}+q^4.
\end{aligned}
\tag{8.4}
\]

Since the three matching prices are strictly increasing for every \(q>1\), the factorization (7.4) implies

\[
F(U_q)<F(V_q).
\tag{8.5}
\]

By Proposition 5.2,

\[
\boxed{
R_k(U_q\to V_q)
\leq
\frac{
\log(q^{20/7}+2q^{26/7})
}{
\log(2q^{22/7}+q^4)
}
<1.
}
\tag{8.6}
\]

For the opposite direction, exchange the placement labels \(B,D\). This interchanges \(X,Y\) and fixes \(Z\), reversing the cyclic orientation.

The corresponding spectral point gives the same upper bound for \(R_k(V_q\to U_q)\).

In fact, because the two tensors differ by an involutive party permutation and local basis changes, their two directional rates agree exactly at every \(q\).

### 8.3. Limiting rate

Let

\[
A_q=q^{20/7}+2q^{26/7},
\qquad
B_q=2q^{22/7}+q^4.
\]

Factoring out the leading powers gives

\[
\frac{\log A_q}{\log B_q}
=
\frac{
\frac{26}{7}\log q+\log(2+q^{-6/7})
}{
4\log q+\log(1+2q^{-6/7})
}.
\tag{8.7}
\]

Consequently,

\[
\lim_{q\to\infty}
\frac{\log A_q}{\log B_q}
=
\frac{26/7}{4}
=
\frac{13}{14}.
\tag{8.8}
\]

Combining with Corollary 7.5 proves

\[
\boxed{
\lim_{q\to\infty}R_k(U_q\to V_q)
=
\lim_{q\to\infty}R_k(V_q\to U_q)
=
\frac{13}{14}.
}
\tag{8.9}
\]

More precisely, (8.7) gives

\[
R_k
\leq
\frac{13}{14}
+
\frac{\log3}{4\log q}.
\tag{8.10}
\]

Together with (7.19), this yields the two-sided estimate

\[
\boxed{
\frac{\log\Lambda}{14\log(3q^6)}
\leq
R_k-\frac{13}{14}
\leq
\frac{\log3}{4\log q}.
}
\tag{8.11}
\]

In particular,

\[
R_k=\frac{13}{14}+\Theta(1/\log q).
\]

### 8.4. The symmetry-broken pair

For the first rectangle placement, the chain has evaluation

\[
g_+=
2^{3/7}3^{4/7}5^{3/7}
=
10^{3/7}3^{4/7}.
\tag{8.12}
\]

For the placement exchanging \(B,D\), its evaluation is

\[
g_-=
2^{4/7}3^{3/7}5^{4/7}
=
10^{4/7}3^{3/7}.
\tag{8.13}
\]

Multiplicativity therefore gives

\[
\boxed{
R_k(U'_q\to V'_q)
\leq
\frac{\log(g_+A_q)}{\log(g_+B_q)}
<1,
}
\tag{8.14}
\]

and

\[
\boxed{
R_k(V'_q\to U'_q)
\leq
\frac{\log(g_-A_q)}{\log(g_-B_q)}
<1.
}
\tag{8.15}
\]

Both upper bounds converge to \(13/14\), since \(g_+,g_-\) are constants independent of \(q\).

For either direction,

\[
R_k
\leq
\frac{13}{14}
+
\frac{\log3+\frac1{14}\log30}{4\log q}.
\tag{8.16}
\]

Combining this with (7.20) proves

\[
\boxed{
\lim_{q\to\infty}R_k(U'_q\to V'_q)
=
\lim_{q\to\infty}R_k(V'_q\to U'_q)
=
\frac{13}{14}.
}
\tag{8.17}
\]

Both primed rates also exceed their limiting value by \(\Theta(1/\log q)\).

No equality of the two primed finite-\(q\) rates is needed.

### 8.5. Numerical illustration

The following values illustrate the proved bounds for the unprimed pair.

| \(q\) | Universal lower bound (7.19) | Rectangle upper bound (8.6) |
|---:|---:|---:|
| 2 | 0.935370 | 0.998570 |
| 3 | 0.933219 | 0.996139 |
| 4 | 0.932367 | 0.993849 |
| 10 | 0.930968 | 0.984899 |
| 100 | 0.929816 | 0.964737 |
| 10,000 | 0.929206 | 0.947372 |
| \(10^{10}\) | 0.928828 | 0.936097 |
| Limit | 0.928571 | 0.928571 |

The table displays bounds. We have not determined the exact finite-\(q\) conversion rates.

---

## 9. Removing the party-permutation symmetry

The unprimed construction has a global symmetry that must be addressed explicitly.

For instance, exchanging \(B,D\) transforms \(U_q\) into \(V_q\) up to local basis permutations.

Thus the unprimed states are inequivalent under labeled local operations but equivalent if arbitrary party permutations are identified.

The common asymmetric chain removes this ambiguity.

### Theorem 9.1. Incomparability under every party permutation

For every integer \(q\geq2\), every field \(k\), and every \(\pi\in S_4\),

\[
R_k(U'_q\to\pi V'_q)<1,
\]

and

\[
R_k(\pi V'_q\to U'_q)<1.
\]

**Proof.**

The identity permutation is covered by (8.14)–(8.15).

Suppose that \(\pi\neq\mathrm{id}\).

The four singleton flattening ranks of \(U'_q\) and \(V'_q\), in the order \(A,B,C,D\), are

\[
(r_A,r_B,r_C,r_D)
=
3q^3(2,6,15,5).
\tag{9.1}
\]

These ranks are field-independent. Indeed, the flattenings of wire products consist, after coordinate changes, of identity matrices tensored with nonzero local vectors, and direct sums add their ranks.

The four entries in (9.1) are pairwise distinct.

The singleton rank vector of \(\pi V'_q\) is a nontrivial permutation of the same four entries.

Two distinct permutations of the same vector cannot dominate one another coordinatewise. Therefore there are parties \(i,j\) such that

\[
r_i(U'_q)<r_i(\pi V'_q)
\]

and

\[
r_j(U'_q)>r_j(\pi V'_q).
\]

Singleton flattening ranks are spectral points.

Using the first inequality in the forward direction gives

\[
R_k(U'_q\to\pi V'_q)
\leq
\frac{\log r_i(U'_q)}
{\log r_i(\pi V'_q)}
<1.
\]

Using the second in the reverse direction proves the other strict inequality. ∎

Consequently, no party permutation can make the primed states equivalent under invertible local maps, local unitaries, or mutual unit-rate asymptotic restriction.

### 9.1. The scope of the symmetry-breaking construction

The \(13/14\) limiting rate in Theorem 2.1 uses fixed party labels.

If a permutation may be chosen freely before the conversion, the best possible limiting rate of the primed family is instead one.

To see this, choose a transposition \(\pi\) exchanging the unprimed orientations. Up to local basis permutations,

\[
U'_q=U_qC_{\mathrm{asym}},
\qquad
\pi V'_q=U_q(\pi C_{\mathrm{asym}}).
\]

For every spectral point \(F\), both chain evaluations lie between \(2\) and \(30\).

Also, by the arithmetic-geometric mean inequality and Lemma 4.2,

\[
F(U_q)
\geq3q^{a+b+c}
\geq3q^2.
\]

Therefore

\[
\frac{\log F(U'_q)}{\log F(\pi V'_q)}
\geq
\frac{\log(3q^2)+\log2}
{\log(3q^2)+\log30}.
\]

The right-hand side tends to one.

Proposition 5.2 and Theorem 9.1 yield

\[
\boxed{
\lim_{q\to\infty}
\max_{\pi\in S_4}
R_k(U'_q\to\pi V'_q)=1.
}
\tag{9.2}
\]

The reverse direction follows identically.

The chain breaks exact and unit-rate permutation equivalence at every fixed \(q\). Its constant resource size makes the permutation obstruction vanish in the large-\(q\) rate when relabeling is freely permitted.

---

## 10. Approximate LOCC conversion

We now work exclusively over \(\mathbb C\) with normalized pure states.

The distinction between exact SLOCC and approximate LOCC is substantial for these families.

For normalized pure states \(\psi,\phi\), define

\[
R_{\mathrm{LOCC}}^{\mathrm{app}}(\psi\to\phi)
\]

as the supremum of rates \(r\) for which deterministic LOCC channels applied to \(n\) input copies produce \(m_n\) output copies with \(m_n/n\to r\) and fidelity with the pure target tending to one.

The protocol below uses the local orthogonality of the flagged summands. Related reversible transformations of locally orthogonal superpositions were studied by Vidal, Dür and Cirac in [*Reversible combination of inequivalent kinds of multipartite entanglement*](https://arxiv.org/abs/quant-ph/0004009).

### Theorem 10.1. Approximate LOCC rates

For every fixed integer \(q\geq2\),

\[
\boxed{
R_{\mathrm{LOCC}}^{\mathrm{app}}(U_q\to V_q)
=
R_{\mathrm{LOCC}}^{\mathrm{app}}(V_q\to U_q)
=1.
}
\tag{10.1}
\]

The corresponding equality holds for \(U'_q,V'_q\).

### 10.1. A coherent deletion operation

We first describe a deterministic LOCC procedure for deleting an EPR pair conditionally on a shared coherent flag.

Let

\[
|\Phi_q\rangle
=
\frac1{\sqrt q}\sum_{j=0}^{q-1}|j,j\rangle.
\]

Suppose that the two endpoints have local copies of a flag determining whether the pair should be retained or deleted.

The desired transformations are

\[
|\mathrm{keep}\rangle|\Phi_q\rangle
\longmapsto
|\mathrm{keep}\rangle|\Phi_q\rangle
\]

and

\[
|\mathrm{delete}\rangle|\Phi_q\rangle
\longmapsto
|\mathrm{delete}\rangle|0,0\rangle,
\]

including arbitrary coherent superpositions of these cases.

#### Lemma 10.2. Coherent conditional deletion

The preceding operation can be performed deterministically by LOCC on the indicated input subspace.

**Proof.**

Let \(P_K,P_D\) be the orthogonal flag projectors at the first endpoint for the keep and delete cases.

For each \(j\in\{0,\ldots,q-1\}\), use the local measurement operator

\[
K_j
=
P_K\otimes\frac{I}{\sqrt q}
+
P_D\otimes |0\rangle\langle j|.
\]

These operators satisfy

\[
\sum_jK_j^\dagger K_j=I.
\]

The first endpoint communicates \(j\) to the second endpoint.

In the keep case, the pair has been multiplied by \(1/\sqrt q\).

In the delete case, the pair has been transformed to

\[
\frac1{\sqrt q}|0,j\rangle.
\]

The second endpoint conditionally applies the cyclic shift sending \(|j\rangle\) to \(|0\rangle\) in the delete case and applies the identity in the keep case.

Thus every measurement outcome produces the requested coherent transformation multiplied by the same amplitude \(1/\sqrt q\).

The classical outcome contains no information about the flag. Discarding it preserves all coherences among the flag components. ∎

The same construction accommodates a third case in which a slot was originally empty, represented by \(|0,0\rangle\). Use \(I/\sqrt q\) and the identity correction in that case.

### 10.2. Concentration of the edge multiplicities

Write \(S\) for either unprimed normalized source state and \(T\) for the other.

The locally flagged decomposition has the form

\[
|S\rangle
=
\frac1{\sqrt3}
\sum_{j=1}^{3}
|j\rangle^{\otimes4}|S_j\rangle,
\tag{10.2}
\]

where each \(S_j\) is a normalized product of six EPR pairs. An analogous decomposition holds for \(T\).

For any fixed edge \(e\) of the complete graph on the four parties, its multiplicity among the three blocks is \(0,1,2\), once each.

For a word

\[
w=(w_1,\ldots,w_n)\in\{1,2,3\}^n,
\]

write \(N_e^S(w)\) for the total number of dimension-\(q\) EPR pairs on edge \(e\) in the product of the source blocks specified by \(w\).

Under the uniform distribution on words,

\[
\mathbb E N_e^S(w)=n,
\qquad
\operatorname{Var}(N_e^S(w))=\frac{2n}{3}.
\tag{10.3}
\]

The same property holds for the target blocks.

Set

\[
t_n=\lceil n^{2/3}\rceil,
\qquad
m_n=n-2t_n
\]

for sufficiently large \(n\).

Call a word \(w\) good if simultaneously for all six edges,

\[
N_e^S(w)\geq n-t_n
\tag{10.4}
\]

and

\[
N_e^T(w_1,\ldots,w_{m_n})
\leq m_n+t_n.
\tag{10.5}
\]

Since \(m_n+t_n=n-t_n\), every good word satisfies

\[
N_e^S(w)\geq
N_e^T(w_1,\ldots,w_{m_n})
\qquad\text{for every }e.
\tag{10.6}
\]

Let \(G_n\) be the set of good words and define

\[
\gamma_n=\frac{|G_n|}{3^n}.
\]

A union bound and Chebyshev's inequality give

\[
1-\gamma_n
\leq
\frac{4(n+m_n)}{t_n^2}
\longrightarrow0.
\tag{10.7}
\]

No independence among different edge counts is required.

### 10.3. The conversion protocol

The input state is

\[
|S\rangle^{\otimes n}
=
3^{-n/2}
\sum_{w\in\{1,2,3\}^n}
|w\rangle^{\otimes4}|S_w\rangle.
\tag{10.8}
\]

One party performs the two-outcome projective measurement determining whether its flag word belongs to \(G_n\), without measuring the individual word.

The good outcome has probability \(\gamma_n\). Its normalized post-measurement state is

\[
|G_n|^{-1/2}
\sum_{w\in G_n}
|w\rangle^{\otimes4}|S_w\rangle.
\tag{10.9}
\]

Conditioned coherently on the local copy of \(w\), each party allocates a fixed-length register of \(2n\) slots per edge (independent of \(w\), since each block uses at most two wires per edge) and rearranges its EPR registers so that the \(N_e^S(w)\) pairs on edge \(e\) occupy slots \(1,\ldots,N_e^S(w)\) while slots \(N_e^S(w)+1,\ldots,2n\) are padded with normalized computational-basis states \(|0,0\rangle\).

For every good word, condition (10.6) supplies at least as many pairs on each edge as the target corresponding to the first \(m_n\) flags requires.

Iterate over all \(6\times 2n=12n\) fixed slots in a deterministic schedule independent of \(w\), applying the three-case coherent operation of Lemma 10.2 (keep for \(r\leq N_e^T(w_1,\ldots,w_{m_n})\), delete for \(N_e^T(w_1,\ldots,w_{m_n})<r\leq N_e^S(w)\), and empty for \(r>N_e^S(w)\)), with the local case determined from \(w\).

Because the outcome probabilities in Lemma 10.2 are independent of \(w\), these operations preserve the superposition over all good words exactly.

Finally, rearrange the retained pairs into the target block ordering by local controlled permutations and uncompute all local control ancillas.

The resulting state, up to fixed product ancillas, is

\[
|\Omega_{G_n}\rangle
=
|G_n|^{-1/2}
\sum_{w\in G_n}
|w\rangle^{\otimes4}
|T_{w_1,\ldots,w_{m_n}}\rangle.
\tag{10.10}
\]

The ideal state before discarding the unused flags is

\[
|\Omega_n\rangle
=
3^{-n/2}
\sum_{w\in\{1,2,3\}^n}
|w\rangle^{\otimes4}
|T_{w_1,\ldots,w_{m_n}}\rangle.
\tag{10.11}
\]

It factors, after grouping the flag registers appropriately, as

\[
|\Omega_n\rangle
=
|T\rangle^{\otimes m_n}
\otimes
|\mathrm{GHZ}_3\rangle^{\otimes(n-m_n)}.
\]

Orthogonality of the words gives

\[
|\langle\Omega_n|\Omega_{G_n}\rangle|^2
=
\gamma_n.
\]

Discarding the final \(n-m_n\) flags in both states cannot decrease fidelity. The partial trace of the ideal state is the pure target, so the good branch has squared fidelity at least \(\gamma_n\) with that target.

On the bad outcome, the parties output an arbitrary fixed product state in the target format. This makes the complete protocol deterministic.

Its squared fidelity with the desired \(m_n\)-copy target is at least

\[
\gamma_n^2\longrightarrow1.
\]

As

\[
\frac{m_n}{n}\longrightarrow1,
\]

we have established an achievable approximate LOCC rate of one.

The construction is symmetric in \(S,T\). It therefore works in both directions.

For the primed pair, independently retain \(m_n\) of the \(n\) copies of the common chain and discard the others.

### 10.4. The upper bound of one

Fix a singleton cut. Let \(D\) denote the common Schmidt rank of the two normalized states on this cut.

By Proposition 3.3 and Corollary 3.4, both states are maximally entangled across the chosen cut on their respective Schmidt supports.

The input of \(n\) copies has Schmidt rank \(D^n\). Every refined pure-state branch of an LOCC protocol has Schmidt rank at most \(D^n\) across this cut.

A normalized vector of Schmidt rank at most \(K\) has squared overlap at most \(K/L\) with a maximally entangled vector of Schmidt rank \(L\geq K\). This follows by projecting the maximally entangled vector onto the first vector's Schmidt support on one side.

Taking convex combinations preserves the same fidelity upper bound.

Thus any LOCC output approximating the \(m\)-copy target, with \(m\geq n\), has squared fidelity at most

\[
D^{n-m}.
\]

Any asymptotic rate strictly greater than one forces the fidelity to tend to zero.

Combining this with the achievable protocol proves Theorem 10.1. ∎

### 10.5. Operational consequence

For each fixed \(q\geq2\), our pairs satisfy

\[
\boxed{
R_{\mathrm{SLOCC}}^{\mathrm{exact}}
<
1
=
R_{\mathrm{LOCC}}^{\mathrm{app}}.
}
\tag{10.12}
\]

There is no contradiction between these results.

A strict gap between exact SLOCC and approximate LOCC rates already arises for bipartite states (for example, diluting maximally entangled pairs into a pure state with smaller entanglement entropy). Here, Theorem 10.1 clarifies the mechanism of our four-party obstruction: the approximate LOCC protocol omits atypical flag words of vanishing total probability, whereas exact restriction must reproduce every nonzero component of the target.

The Strassen spectral obstruction remains sensitive to the omitted components even when their total quantum probability vanishes asymptotically.

We do not determine the exact deterministic LOCC conversion rate or the exact stochastic conversion rate with a prescribed success-probability exponent. These are separate operational questions. For the latter framework, see Jensen and Vrana, [*The asymptotic spectrum of LOCC transformations*](https://arxiv.org/abs/1807.05130); for vanishing-error asymptotic LOCC rates with sublinear quantum communication characterized via asymptotically continuous additive entanglement measures, see Vrana, [*Asymptotic continuity of additive entanglement measures*](https://arxiv.org/abs/2107.08537).

---

## 11. Further structural consequences

### 11.1. Tree metrics cannot distinguish the pair

#### Proposition 11.1

If the wire pseudometric of a spectral point is a tree pseudometric, then

\[
F(U_q)=F(V_q)
\]

and

\[
F(U'_q)=F(V'_q).
\]

**Proof.**

For every four-point tree metric, the two largest of the three perfect-matching sums are equal.

To see this, consider the minimal subtree connecting the four marked vertices. After suppressing degree-two vertices and allowing zero-length edges, the subtree consists of pendant edges and a possible central edge.

Each perfect-matching sum contains the same total contribution from the pendant edges. Two of the matchings traverse the central edge twice, while the remaining matching avoids it.

Thus two matching lengths coincide.

Equation (7.4) then gives \(P=Q\). Multiplying by the common chain preserves equality. ∎

This provides a precise explanation of the need for non-tree spectral geometry.

A recent preprint studies the tree metrics realized by several established explicit spectral families, including grouped singleton quantum functionals and laminar constructions. See [*Known explicit points of the asymptotic spectrum give only tree metrics on wires*](https://hexagonmath.org/pdf/2612.01168v1).

Our argument only needs the elementary tree-metric identity itself.

### 11.2. All proper grouping invariants fail to decide exact asymptotic restriction

Theorem 2.1 has an immediate consequence.

Any invariant determined solely by the family of local-equivalence classes of all proper groupings takes the same value on \(U_q,V_q\), and likewise on the primed pair.

This includes arbitrary combinations of such invariants, even nonlinear ones.

Nevertheless, the two states differ under spectral points on the original four-party system.

Thus the collection of exact proper-grouping equivalence classes is insufficient to determine the full asymptotic restriction preorder.

### 11.3. Equal asymptotic ranks do not settle the comparison

The unprimed states are related by a party permutation. Consequently they have equal tensor rank, equal border rank and equal asymptotic tensor rank.

Their strict bidirectional conversion obstruction therefore cannot be established by comparing their ordinary asymptotic ranks alone.

The proof uses the simultaneous evaluation of the two tensors at the same labeled spectral point.

---

## 12. Related work and novelty assessment

### 12.1. Equal marginal spectra and inequivalent states

The insufficiency of subsystem spectra for distinguishing multipartite entanglement is established in the literature.

Kraus constructs multipartite pure states with matching subsystem entropy data that remain locally inequivalent and incomparable under the local transformations considered there. See [*Local unitary equivalence and entanglement of multipartite pure states*](https://arxiv.org/abs/1005.5295).

The present result imposes the stronger condition that all three-party systems obtained by merging any pair are themselves exactly locally equivalent.

### 12.2. Absolutely maximally entangled states already give merger-equivalent examples

There is a particularly important precedent.

Rather, Ramadas, Kodiyalam and Lakshminarayan prove that four-party absolutely maximally entangled states have infinitely many LU-equivalence classes for every local dimension \(d\geq4\). See [*Absolutely maximally entangled state equivalence and the construction of infinite quantum solutions to the problem of 36 officers of Euler*, Theorem 2](https://arxiv.org/abs/2212.06737).

Any two four-party AME states of the same local dimension become locally unitarily equivalent after every pair merger.

Indeed, after merging \(A,B\), either state is maximally entangled across

\[
AB\mid CD
\]

with Schmidt rank \(d^2\). The reduced state on \(CD\) is \(I/d^2\). The two purifications are therefore related by a unitary acting on \(AB\) alone.

Exactly the same argument applies to every other merger.

Thus merger equivalence combined with global LU inequivalence already follows from established AME results.

The additional property proved in this manuscript is a strict, quantified obstruction to asymptotic restriction, in both directions, for an explicit family.

### 12.3. Coarse-graining equivalence and multipartite invariants

Carrozza, Chevrier and Lionni develop a systematic framework for comparing multipartite states through coarser party structures in [*Tensor invariants for multipartite entanglement classification*, Section 2.6](https://arxiv.org/html/2604.02269v4#S2.SS6).

This framework is directly relevant to the distinction between full multipartite equivalence and equivalence after grouping.

A further nearby construction appears in the November 18, 2026 research note [*A five-party qubit counterexample to stabilizer multi-entropy collapse*](https://irsi.ai/notes/five-party-stabilizer-counterexample/). The note reports five-party stabilizer states that become locally equivalent after every proper merger while differing in a genuine multi-entropy.

The note explicitly identifies itself as an AI-developed research draft without independent human or journal peer review. Its claimed separation concerns a five-party entropy invariant. It does not establish the four-party asymptotic restriction rate considered here.

These precedents make a broad priority claim concerning merger equivalence inappropriate.

### 12.4. Asymptotic SLOCC and graph tensors

The connection between asymptotic SLOCC and algebraic complexity is longstanding.

Chitambar, Duan and Shi relate the preparation of a triangle of EPR pairs from GHZ states to the matrix multiplication exponent in [*Tripartite entanglement transformations and tensor rank*](https://arxiv.org/abs/0805.2977).

Vrana and Christandl develop asymptotic stochastic conversion methods in [*Asymptotic entanglement transformation between W and GHZ states*](https://arxiv.org/abs/1310.3244).

Christandl, Vrana and Zuiddam develop the spectral framework in [*Universal points in the asymptotic spectrum of tensors*](https://arxiv.org/abs/1709.07851).

The three-party GHZ-versus-triangle example is especially relevant conceptually. A dimension-\(q^2\) GHZ state and a triangle of dimension-\(q\) EPR pairs have identical Schmidt spectra across all three bipartitions. Their asymptotic conversion question is governed by matrix multiplication.

Our four-party construction imposes an additional level of indistinguishability through all six three-party mergers. On the vanishing-error side, Vrana's characterization via asymptotically continuous additive entanglement measures ([*Asymptotic continuity of additive entanglement measures*](https://arxiv.org/abs/2107.08537)) provides a complementary perspective alongside our explicit coherent-deletion LOCC protocol in Section 10.

### 12.5. Recent spectral geometry

Recent developments already use CAT(0) and Ptolemaic inequalities in graph-tensor asymptotic rank.

Zhou develops asymptotic spectral geometry over arbitrary fields—including Ptolemy’s inequality for CAT(0) wire metrics and negative type on subsets of at most six sites, real-tree spectral hulls, fractional matching capacities, and asymptotic rank and circuit-size bounds for graph tensors—in [*Asymptotic Spectral Geometry and the Complexity of Tensors*](https://arxiv.org/abs/2611.38525v3) (v3, December 7, 2026). We do not claim the Ptolemaic property of CAT(0) spectral metrics as new; Theorem 6.1 records the elementary four-point matching corollary needed for our cyclic direct-sum construction.

Wang, Cao, Li and Gao study weighted graph tensors and their restrictions to at most three blocks in [*Three-Block Bounds for the Asymptotic Rank of Weighted Graph Tensors*](https://arxiv.org/abs/2611.37796).

Tomar develops geometric bounds for tensors and graph tensors in [*Euclidean prices for tensors and graphs*](https://hexagonmath.org/pdf/2612.00226v4).

Lepiarz derives quantitative Ptolemaic gaps for graphs with triangle decompositions in [*A uniform Ptolemaic gap for graphs with a triangle decomposition*](https://hexagonmath.org/pdf/2612.01641v1).

The present construction uses a cyclic direct sum of alternative graph tensors. Its separation depends on the alternating polynomial in the three perfect-matching evaluations. The universal matching inequality then supplies the optimal limiting ratio.

### 12.6. Bounded prior-art conclusion

The literature search conducted for this draft did not identify an earlier result establishing all of the following properties simultaneously.

1. An explicit pair of four-party pure states.
2. Exact local equivalence after all six pair mergers.
3. Strict asymptotic restriction rates below one in both directions.
4. A sharp limiting rate of \(13/14\).
5. The same limiting labeled rate after eliminating all global party-permutation equivalences.
6. Approximate LOCC conversion rate one in both directions.

The most defensible contribution is the combination of these properties and its quantitative proof.

The absence of a match in the searched literature does not establish priority. A specialist literature review remains appropriate before making a first-discovery claim.

---

## 13. Conclusion

The two cyclic direct sums

\[
U_q=X^2Y\oplus Y^2Z\oplus Z^2X,
\]

\[
V_q=XY^2\oplus YZ^2\oplus ZX^2
\]

give a four-party conversion obstruction invisible after every proper grouping.

The spectral difference is exactly

\[
F(V_q)-F(U_q)
=
(F(X)-F(Y))(F(Y)-F(Z))(F(Z)-F(X)).
\]

The universal geometry of the asymptotic spectrum forces the three matching lengths to satisfy

\[
c^2\leq a^2+b^2.
\]

The optimal exponent comparison occurs at the Pythagorean ratio

\[
a:b:c=3:4:5.
\]

A Euclidean rectangle realizes that ratio, and the finite-sum comparison proves that the limiting obstruction is approached strictly from above.

Consequently, over every field,

\[
\boxed{
\lim_{q\to\infty}R_k(U_q\to V_q)
=
\lim_{q\to\infty}R_k(V_q\to U_q)
=
\frac{13}{14}.
}
\]

The same conclusion holds for the symmetry-broken pair with fixed party labels.

For every member of either family over \(\mathbb C\), approximate asymptotic LOCC conversion is reversible at rate one.

The construction isolates a genuinely four-party obstruction to exact asymptotic restriction and exhibits its disappearance under vanishing-error conversion.

---

# Appendix A. Mathematical red-team report

This appendix records the principal possible failure modes and their resolution.

## A.1. Source fidelity

The four local source files used for the geometry and normalization checks were compared with the GitHub blobs at the pinned commit.

| Source file | Git blob SHA-1 | Verification |
|---|---|---|
| `main.tex` | `724e7c8cb2e5fa6f7045d4698225bab7dc5f214b` | Match |
| `intro.tex` | `badaa033ae1b8c48848922d57a6ac5d4e6aaebac` | Match |
| `prices.tex` | `408773173318cb2dc09b5d288d021c969b7fed76` | Match |
| `curvature.tex` | `9269654e26f361ff7b130ae3adcc8007db719a04` | Match |

The corresponding local SHA-256 digests are

```text
main.tex
97ca6821da2c20587dda3b9a3d56f1813292b118fd198287952521a8fcb86d0a

intro.tex
d954afc0f54489e16d5e16b2b3df701f89653bed99e6c6dab822b0637b6b5ccf

prices.tex
46297bc9dde7ccd5e3ceccdad65b08eafde0fc269593d42835d28b8b52180243

curvature.tex
917a2c4cfd3a17f2a3feadceb4a30067061e7963d140f3a0cf90aee1cab19bd1
```

There is no separate `spectra.tex` in this pinned manuscript directory. The relevant section is labeled `sec:spectra` and appears in `prices.tex`.

## A.2. Hypothesis and soundness checks

| Potential failure | Resolution | Status |
|---|---|---|
| Curvature theorem applies only to selected spectral points | Every spectral point induces a spectral space after quotienting zero distances. The geodesic extension preserves prices. | Resolved |
| Curvature requires a complete geodesic starting configuration | The extension theorem supplies such a space. | Resolved |
| Algebraic closure required | The spectral-space and curvature statements use arbitrary fields. Algebraic closure enters a separate geometric-closure result unused here. | Resolved |
| Positive characteristic invalidates the wire construction | The explicit wire restrictions use basis maps and equality contractions valid over every field. The spectral comparison theorem also holds over every field. | Resolved |
| Characteristic two invalidates the alternating polynomial | Its evaluation occurs in the real-valued asymptotic spectrum. The tensor construction uses direct sums with positive multiplicities. | Resolved |
| A spectral value could vanish | Every nonzero tensor restricts to \(1\). | Resolved |
| A target logarithm could vanish | Each of \(U_q,V_q,U'_q,V'_q\) restricts to \(\Delta(3)\). | Resolved |
| Distinct sites may have zero distance | The metric quotient handles this case, and the matching inequality allows repeated points. | Resolved |
| Matching scale \(c\) could approach zero | The spanning-star inequalities give \(c\geq2/3\). | Resolved |
| The finite direct sum contributes an uncontrolled \(\log3\) error | Theorem 7.4 proves \(P^{14}\geq\Lambda Q^{13}\) uniformly. | Resolved |
| Sorting the matching prices changes the construction | Sorting either preserves or exchanges the cyclic orientations. | Resolved |
| Leading exponent equality might fail at finite \(q\) | The actual finite rates are strictly above \(13/14\). | Resolved |
| Strassen's auxiliary diagonal resources alter the operational rate | The source supplies each required subexponential diagonal using \(o(n)\) copies. | Resolved |
| Rectangle normalization uses its diagonal | The spectral point is normalized by its mean width \(7\). | Resolved |
| A Euclidean reflection reverses the obstruction automatically | The proof explicitly exchanges the placement labels \(B,D\). | Resolved |
| Merging creates unused local flag sectors | The occupied-sector permutations extend to the full local spaces. | Resolved |
| The original states are globally equivalent under relabeling | This is explicitly acknowledged and addressed by the asymmetric chain. | Resolved |
| A common tensor factor can change a conversion rate | Both spectral bounds are rederived after including the chain. | Resolved |
| Nonidentity permutations might preserve the primed pair | The four distinct singleton ranks exclude every nonidentity permutation. | Resolved |
| The primed limit remains \(13/14\) if relabeling is free | This stronger claim is false. Equation (9.2) gives the correct limit of one. | Corrected |
| Exact SLOCC rates might coincide with approximate LOCC rates | Section 10 proves approximate LOCC rates of one. | Resolved |
| The LOCC protocol decoheres the flagged superposition | Lemma 10.2 makes every outcome amplitude independent of the flag. | Resolved |
| Merger equivalence alone is novel | Four-party AME states already supply inequivalent merger-equivalent examples. | Corrected |

## A.3. Independent finite-dimensional checks

In a separate check beyond the bundled Python replay, sparse tensor supports were constructed directly for \(q=2,3,4\).

For each block, six independent labels were enumerated. The local coordinates were formed by concatenating the three incident wire labels with the local summand flag.

The checks covered all seven cuts, all six mergers and all 24 party permutations.

For the Schmidt spectra, the integer flattening rows were partitioned by equality of their supports. Distinct support classes were verified to have disjoint column supports.

A class consisting of \(m\) identical rows, each containing \(\ell\) ones, contributes a single nonzero eigenvalue \(m\ell\) to the unnormalized Gram matrix. This permits an exact integer check without floating-point eigendecomposition.

The observed unnormalized nonzero Gram eigenvalues agreed with

\[
q^{6-k}
\quad\text{with multiplicity }q^k
\]

for each crossing count \(k\) of each unprimed block.

For the primed tensors, they agreed with

\[
q^{6-k}\frac{30}{h_S}
\quad\text{with multiplicity }h_S q^k.
\]

| \(q\) | Nonzero entries per unprimed tensor | Nonzero entries per primed tensor | Exact Gram checks |
|---:|---:|---:|---|
| 2 | 192 | 5,760 | Passed |
| 3 | 2,187 | 65,610 | Passed |
| 4 | 12,288 | 368,640 | Passed |

An additional exact integer sweep tested all 129,855 ordered triples satisfying

\[
0\leq a\leq b\leq c\leq150,\qquad
c\geq1,\qquad
a^2+b^2\geq c^2.
\]

The sweep verified

- all three weak-majorization partial-sum inequalities,
- the two inequalities in (7.17),
- the equality characterization \(a:b:c=3:4:5\) in Lemma 7.1.

All checks passed.

These computations supplement the general proofs. They are unnecessary for their validity.

## A.4. Machine-checked Lean 4.34.1 formalization and reproducible verification

All 13 release modules compile with warnings treated as errors under `leanprover/lean4:v4.34.1` and Mathlib `v4.34.1`. The combined file `lean_v110_unconditional.stdout` records 97 distinct `#print axioms` checks. The only reported axioms are `propext`, `Classical.choice` and `Quot.sound`.

| Lean modules | Local theorems checked | Upstream checks | Total |
|---|---:|---:|---:|
| `CrownJewel1` | 34 | 0 | 34 |
| `CrownJewel1OAIBridge` | 6 | 2 | 8 |
| `Rate`, `CJ1Rate`, `Blocks`, `Statement` | 25 | 0 | 25 |
| `SiteBridge`, `Rectangle`, `Upper`, `Gap`, `Threshold`, `SharpTarget` | 28 | 0 | 28 |
| `UnconditionalUpperClose` | 1 | 1 | 2 |
| **Total** | **94** | **3** | **97** |

- **End-to-End Operational `OAI` Tensor-Rate Formalization (`Rate.lean`, `CJ1Rate.lean`, `Blocks.lean`, `Statement.lean` — 25 declarations checked in `lean_operational.stdout`):** Imports OpenAI's pinned `OAI` Lean repository (`0a7d702ba75db81ba09de7600adeefcd637588c1`) directly and proves, over **every field \(k\)** and **every integer \(q \geq 2\)** with **zero assumed price caps and zero assumed CAT(0)/Ptolemy hypotheses**:
  - Proposition 5.2 (`ExactRate.prop_5_2`): ordinary exact restriction rate (Eq. 2.1, no ancillary diagonal) equals the attained minimum of spectral log-ratios whenever source and target supply a binary diagonal, using `OAI`'s `tensor_strict_spectral_comparison` and eliminating ancillary diagonals via constant supply overhead;
  - Concrete `OAI` tensor construction (`CJ1Rate.lean`): constructs \(U_q, V_q, U'_q, V'_q\) directly from `OAI` wires (`E_AB(2)E_BC(3)E_CD(5)` chain), proves the \(3q^6\) price cap and \(2 \leq F(C_{\mathrm{asym}}) \leq 30\) bounds, and proves **Corollary 7.5 (both Eqs. 7.19 and 7.20 in all four directions)** for the exact operational supremum (Eq. 2.1);
  - Independent definitional statement check (`Statement.lean`, `RateTarget.equations_7_19_and_7_20`): independently restates Eqs. (2.1)–(2.6) and (7.19)–(7.20) using only upstream `OAI` tensor operations and requires definitional type equality with `CJ1Rate.corollary_7_5 k q hq` (6/6 statement-mutation negative controls rejected by type mismatch);
  - Eventual block-restriction theorem (`Blocks.lean`, `CJ1Rate.simultaneous`, `CJ1Rate.strict_lower_2_8`): proves the strict lower half of Eq. (2.8) and shows that for every fixed field \(k\) and \(q \geq 2\), there exists a common \(N\) such that \(S^{14n} \geq T^{13n+1}\) holds simultaneously in all four directions for all \(n \geq N\).
- **Direct `OAI` CAT(0) Bridge (`CrownJewel1OAIBridge.lean` — 6 local theorems and 2 upstream checks in `lean_oai_bridge.stdout`):** Verifies `#print axioms` on `OAI.Computability.VPVNP.WireTensor.SpectralPoint.catZero_embedding` and `tensor_strict_spectral_comparison`, proves Lemma 6.2 (Ptolemy) and the quadrilateral inequality directly from `OAI`'s `HasCATZeroSegments`, and proves Corollary 6.3 (\(c^2 \leq a^2 + b^2\)) and Theorem 7.4 (\(\Lambda Q^{13} \leq P^{14}\)) unconditionally for every four-party `SpectralPoint k (Fin 4)`.
- **Standalone Lean 4.34.1 Suite (`CrownJewel1.lean` — 34 declarations checked in `lean_check.stdout`):** Covers Lemma 7.1 (sharp \(13/14\) minimum and unique \(3:4:5\) minimizer), the contrasting \(7/8\) triangle-inequality-only floor (unique \(1:2:3\) minimizer and strict gap \(13/14 - 7/8 = 3/56 > 0\)), Proposition 7.3, Theorem 7.4, the scalar bounds used in Corollary 7.5, finite-\(q\) strict separation on the \(3 \times 4\) rectangle (\(W(S)=7\)), combinatorial equality of merged edge-count profiles across all six pair mergers and cut signatures across all seven bipartitions (while tensor-level local-permutation equivalence rests on Propositions 3.3 and 3.5 together with the entry-by-entry Python checks), injectivity of the asymmetric chain rank multipliers \((2,6,15,5)\) breaking all 23 non-identity party permutations, and Proposition 11.1 (Buneman tree-metric indistinguishability).
- **Python verification.** The standard-library script `verify_crown_jewel_1.py` checks all six mergers entry by entry for both pairs at \(q=2,3\), with up to 65,610 nonzero entries and singleton ranks \((162,486,1215,405)\) at \(q=3\) for the primed pair. It computes rational squared Schmidt spectra across all seven cuts and checks the action of \(S_4\) on edge profiles and ranks. The 107,957-point grid, 3,660 samples for Theorem 7.4, Corollary 7.5 examples and eight quartet-tree tests use floating-point arithmetic.
- **Scope.** The operational restriction bounds and limits use the constructed `OAI` tensors. The full basis-permutation and Schmidt-spectrum arguments in Section 3, the permutation argument in Section 9 and the approximate LOCC result over \(\mathbb C\) in Section 10 are paper proofs. The README gives separate commands for checking stored receipts and rebuilding the Lean modules.

## A.4b. Machine-checked upper bounds, uniform gap bounds and necessary copy counts (v1.1.0)

Fix a field \(k\) and an integer \(q\ge2\). Consider the two directions within each of \((U_q,V_q)\) and \((U'_q,V'_q)\) with fixed party labels.

1. **Rectangle bounds.** `SiteBridge.lean` transfers normalized `SiteTensor` evaluations to `WireTensor.SpectralPoint`. Given `OAI.Hierarchy.HasSpectralFlat k 2`, `Rectangle.lean` verifies the five hypotheses of `flatDiagonalLaw` and computes the normalized mean width \(W=3+4=7\) from the sum of two orthogonal segments. `Upper.lean` proves (8.6) in both directions and (8.14)–(8.15), including strictness below one.

2. **Uniform gap bounds.** With \(A=A_q\) and \(B=B_q\) from Section 8.3, the identity
   \[
   4q^{24/7}B-A^2=q^{40/7}(4q^{6/7}-1)>0
   \]
   and \(B\ge q^4\) give \(A^{14}<2^{14}B^{13}\). The two chain factors satisfy \(1\le g_+\le g_-\le6\) since \(g_-^7=10^4\cdot3^3=270000<6^7\). Set \(D=2^{14}=16384\) for the unprimed pair and \(D=6\cdot2^{14}=98304\) for the primed pair. Using (7.19)–(7.20) and \(90\le q^7\) for the lower bound, `RectangleRate.finite` in `Gap.lean` gives
   \[
   0<\frac{\log\Lambda}{182}\le\left(R_k-\frac{13}{14}\right)\log q<\frac{\log D}{56},
   \qquad R_k<1.
   \]
   The constants are independent of the field. `RectangleRate.limits` proves all four limits as \(q\to\infty\).

3. **Necessary copy counts.** For integers \(n\ge1\) and \(d\ge0\), a restriction \(S_q^{14n}\ge T_q^{13n+d}\) implies \(R_k\ge13/14+d/(14n)\). Hence `RectangleRate.block_thresholds` in `Threshold.lean` gives
   \[
   q^{4d}<D^n.
   \]
   For \(d=1\), `RectangleRate.quantifier_order` combines the eventual common threshold at each fixed \(k,q\) with exclusion in all four directions whenever \(q^4\ge98304^n\). For any \(d\ge1\) the same exclusion follows from \(q^{4d}\ge q^4\). Thus no eventual threshold works uniformly in \(q\).

4. **Unconditional results.** `SharpTarget.Result k` restates the four upper bounds, limits and necessary copy-count inequalities using the upstream tensor operations and the supremum in (2.1). In `UnconditionalUpperClose.lean`, `SharpTarget.unconditional_result` applies `SharpTarget.check` to `OAI.Hierarchy.HasSpectralFlat.plane k` from the pinned `OAI/Hierarchy/Flat.lean`. The explicit gap bounds in item 2 and the quantifier statement in item 3 are separate theorems. Applying `RectangleRate.finite` and `RectangleRate.quantifier_order` to the same plane proof discharges their geometric premise over every field.

## A.5. Open mathematical questions

1. Determine the exact finite-\(q\) values of the four restriction rates.
2. Determine the sharp second-order coefficient of \(1/\log q\) in their asymptotic expansions.
3. Construct an explicit merger-equivalent four-party pair retaining a strict limiting rate gap below one even when the most favorable party permutation is allowed.
4. Determine the smallest local dimensions supporting a bidirectional asymptotic restriction gap under all six exact merger equivalences.
5. Determine the exact deterministic LOCC and success-probability-constrained stochastic rates of these families.
