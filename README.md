# Four-party tensors indistinguishable under every proper grouping have limiting asymptotic conversion rate 13/14

**Ainders Math Lab** — Anders Houlberg, with Joan, Astra, Anton & Gemini ([ainders.dk](https://ainders.dk))  
**Release:** `v1.0.0` (14 December 2026)

## Headline Result

For every integer $q \ge 2$, let $X = E_{AB}(q)E_{CD}(q)$, $Y = E_{AD}(q)E_{BC}(q)$, $Z = E_{AC}(q)E_{BD}(q)$ be the three perfect-matching EPR tensors on four parties $\{A,B,C,D\}$, and define the cyclic flagged direct sums:

$$U_q = X^2Y \oplus Y^2Z \oplus Z^2X, \qquad V_q = XY^2 \oplus YZ^2 \oplus ZX^2$$

(and symmetry-broken $U'_q = U_q C_{\mathrm{asym}}$, $V'_q = V_q C_{\mathrm{asym}}$ with $C_{\mathrm{asym}} = E_{AB}(2)E_{BC}(3)E_{CD}(5)$).

1. **Indistinguishable under every proper grouping:** Over $\mathbb{C}$, $U_q$ and $V_q$ (and $U'_q, V'_q$) have identical complete Schmidt spectra across all **7 bipartitions**; over every field, they become **exactly equivalent by local basis permutations** whenever any two parties are merged (**all 6 pair mergers**).
2. **Sharp limiting exact asymptotic SLOCC rate $13/14$:** Over every field $k$ and every $q \ge 2$,
   $$\frac{13}{14} + \frac{\log \Lambda}{14\log(3q^6)} \le R_k(U_q \to V_q) = R_k(V_q \to U_q) \le \frac{\log(q^{20/7}+2q^{26/7})}{\log(2q^{22/7}+q^4)} < 1, \qquad \Lambda = \frac{5}{4^{4/5}} \approx 1.64938,$$
   with sharp limit $\lim_{q\to\infty} R_k = \frac{13}{14}$ (and likewise for fixed-label $U'_q, V'_q$; for every fixed $q \ge 2$, $U'_q$ and $\pi V'_q$ are strictly incomparable under all 24 party permutations $\pi \in S_4$).
3. **Why CAT(0) nonpositive curvature is strictly essential:** Every Buneman tree metric gives $F(U_q) = F(V_q)$ (Proposition 11.1). The wire triangle inequality alone ($c \le a+b$) only yields a universal floor of **$7/8$** (attained at $1:2:3$). OpenAI's CAT(0) curvature theorem for Strassen's asymptotic spectrum forces $c^2 \le a^2+b^2$, strictly raising the universal floor by $3/56$ to the sharp Euclidean $3 \times 4$ rectangle optimum **$13/14$** (attained at $3:4:5$).
4. **Obstruction lives in atypical blocks:** Over $\mathbb{C}$, vanishing-error deterministic approximate LOCC achieves $R_{\mathrm{LOCC}}^{\mathrm{app}}(U_q \to V_q) = R_{\mathrm{LOCC}}^{\mathrm{app}}(V_q \to U_q) = 1$ (and likewise for $U'_q, V'_q$).

## Machine-Checked Lean 4.34.1 Proofs (67 Receipts: 65 New Declarations + 2 Upstream `OAI` Axiom Checks)

Built directly on OpenAI's pinned `openai/math` repository (`0a7d702ba75db81ba09de7600adeefcd637588c1`, `leanprover/lean4:v4.34.1`), zero errors, zero warnings, zero `sorry`, exclusively `[propext, Classical.choice, Quot.sound]`:

- **End-to-End Operational `OAI` Rate Proofs (`Rate.lean`, `CJ1Rate.lean`, `Blocks.lean`, `Statement.lean` — 25 declarations):** Constructs the actual four-party `OAI` tensors $U_q, V_q, U'_q, V'_q$ directly from `OAI` wires, proves Proposition 5.2 (Strassen duality for ordinary tensor powers), proves **Corollary 7.5 (Eqs. 7.19–7.20) in all four directions** for the exact operational supremum $R_k$ (Eq. 2.1) with definitional statement verification (`Statement.lean`), and proves eventual block restrictions $S^{14n} \ge T^{13n+1}$ (`Blocks.lean`) over every field $k$ and every $q \ge 2$ with **zero assumed price caps or geometric hypotheses**.
- **Direct `OAI` CAT(0) Bridge (`CrownJewel1OAIBridge.lean` — 8 receipts: 6 new declarations + 2 upstream `OAI` axiom checks):** Imports `OAI.Computability.VPVNP.WireTensor.SpectralPoint.catZero_embedding` & `tensor_strict_spectral_comparison` and proves Lemma 6.2 (Ptolemy), Corollary 6.3 ($c^2 \le a^2+b^2$), and Theorem 7.4 ($\Lambda Q^{13} \le P^{14}$) unconditionally for every `SpectralPoint k (Fin 4)`.
- **Standalone Suite (`CrownJewel1.lean` — 34 declarations):** Lemma 7.1 ($13/14$ minimum & unique $3:4:5$ minimizer), $7/8$ triangle-inequality-only contrast (`13/14 - 7/8 = 3/56 > 0`), Proposition 7.3, Theorem 7.4, Corollary 7.5, finite-$q$ rectangle separation, combinatorial edge-count & cut-signature equality across all 6 mergers & 7 bipartitions (paired with entry-by-entry tensor checks in Python), $(2,3,5)$ rank injectivity, and Proposition 11.1 (Buneman tree metrics).
- **Exact Python Verification (`verify_crown_jewel_1.py`, zero-dependency, `PYTHONOPTIMIZE=1`-safe):** Entry-for-entry verification up to 65,610 nonzeros ($q=3$), exact rational `Fraction` Schmidt spectra across all 7 cuts, $S_4$ checks, 107,957-point grid sweep, 3,660-point Theorem 7.4 sweep, and Proposition 11.1 tree-metric checks.

## Quick Verification

```bash
bash verify_all.sh
```

### Reproducing the Lean 4.34.1 Builds

`verify_all.sh` replays the exact Python suite (`PYTHONOPTIMIZE=1`-safe) and checks the committed `lean_*.stdout` receipts. To recompile all six `.lean` modules from scratch against OpenAI's pinned repository (`openai/math` commit `0a7d702ba75db81ba09de7600adeefcd637588c1`, toolchain `leanprover/lean4:v4.34.1`, Mathlib `d13f23b723b8a846827a245b89c10fc7d3f11612`), build `OAI.Computability.VPVNP.WireCATZero` and `OAI.Computability.VPVNP.TensorSpectralComparison` inside the `v4.34.1` Lake harness and run:

```bash
lake env lean CrownJewel1.lean
lake env lean CrownJewel1OAIBridge.lean
lake env lean Rate.lean && lake env lean CJ1Rate.lean && lake env lean Blocks.lean && lake env lean Statement.lean
```
