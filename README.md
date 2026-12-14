# Four-party tensors indistinguishable under every proper grouping have limiting asymptotic conversion rate 13/14

**Ainders Math Lab** — Anders Houlberg, with Joan, Astra, Anton & Gemini ([ainders.dk](https://ainders.dk))  
**Release:** `v1.1.0` (14 December 2026)

## Headline Result

For every integer $q \ge 2$, let $X = E_{AB}(q)E_{CD}(q)$, $Y = E_{AD}(q)E_{BC}(q)$, $Z = E_{AC}(q)E_{BD}(q)$ be the three perfect-matching EPR tensors on four parties $\{A,B,C,D\}$, and define the cyclic flagged direct sums:

$$U_q = X^2Y \oplus Y^2Z \oplus Z^2X, \qquad V_q = XY^2 \oplus YZ^2 \oplus ZX^2$$

(and symmetry-broken $U'_q = U_q C_{\mathrm{asym}}$, $V'_q = V_q C_{\mathrm{asym}}$ with $C_{\mathrm{asym}} = E_{AB}(2)E_{BC}(3)E_{CD}(5)$).

1. **Indistinguishable under every proper grouping:** Over $\mathbb{C}$, each pair has the same complete Schmidt spectra across all **7 bipartitions**. Over every field, each pair becomes **exactly equivalent by local basis permutations** after any of the **6 pair mergers**.
2. **Exact asymptotic restriction rates converge to $13/14$.** Over every field $k$ and every $q \ge 2$,
   $$\frac{13}{14} + \frac{\log \Lambda}{14\log(3q^6)} \le R_k(U_q \to V_q) = R_k(V_q \to U_q) \le \frac{\log(q^{20/7}+2q^{26/7})}{\log(2q^{22/7}+q^4)} < 1, \qquad \Lambda = \frac{5}{4^{4/5}} \approx 1.64938,$$
   and the common rate tends to $13/14$. Both primed rates have this same limit with fixed labels. Their finite-$q$ bounds use the chain factors in (7.20) and (8.12)–(8.15). For every fixed $q \ge 2$, $U'_q$ and $\pi V'_q$ are strictly incomparable for all 24 permutations $\pi \in S_4$. Maximizing over permutations before taking the limit gives one by (9.2). Over $\mathbb C$, restriction corresponds to exact SLOCC.
3. **CAT(0) curvature sharpens the leading-exponent bound.** Every Buneman tree metric gives $F(U_q) = F(V_q)$ (Proposition 11.1). The wire triangle inequality alone ($c \le a+b$) only yields a universal floor of **$7/8$** (attained at $1:2:3$). OpenAI's CAT(0) curvature theorem for Strassen's asymptotic spectrum forces $c^2 \le a^2+b^2$, strictly raising the universal floor by $3/56$ to the sharp Euclidean $3 \times 4$ rectangle optimum **$13/14$** (attained at $3:4:5$).
4. **Obstruction lives in atypical blocks:** Over $\mathbb{C}$, vanishing-error deterministic approximate LOCC achieves $R_{\mathrm{LOCC}}^{\mathrm{app}}(U_q \to V_q) = R_{\mathrm{LOCC}}^{\mathrm{app}}(V_q \to U_q) = 1$ (and likewise for $U'_q, V'_q$).

### What is new in v1.1.0

- **Four rectangle bounds and limits.** The 28 theorems in `SiteBridge.lean`, `Rectangle.lean`, `Upper.lean`, `Gap.lean`, `Threshold.lean` and `SharpTarget.lean` establish the upper bounds (8.6), (8.14) and (8.15), the four limits and field-independent two-sided $\Theta(1/\log q)$ gap bounds.
- **Necessary copy counts.** In either direction within a pair, $S^{14n} \ge T^{13n+d}$ with integers $n\ge1$ and $d\ge0$ requires $q^{4d}<16384^n$ for the unprimed pair and $q^{4d}<98304^n$ for the primed pair. For $d=1$ the eventual threshold can depend on $k,q$. No single threshold works for all $q$.
- **Unconditional proof over every field.** In `UnconditionalUpperClose.lean`, `SharpTarget.unconditional_result` supplies the premise `OAI.Hierarchy.HasSpectralFlat k 2` of `SharpTarget.check` using `OAI.Hierarchy.HasSpectralFlat.plane k`. Applying `RectangleRate.finite` to that plane proof gives the explicit gap bounds.

## Machine-checked Lean 4.34.1 proofs

The 13 release modules compile without warnings or proof placeholders against `openai/math` commit `0a7d702ba75db81ba09de7600adeefcd637588c1`. The **97 distinct axiom reports** cover 94 local theorems and three upstream theorems. They use only `propext`, `Classical.choice` and `Quot.sound`. Appendix A.4 gives the breakdown.

- **End-to-End Operational `OAI` Rate Proofs (`Rate.lean`, `CJ1Rate.lean`, `Blocks.lean`, `Statement.lean` — 25 declarations):** Constructs the actual four-party `OAI` tensors $U_q, V_q, U'_q, V'_q$ directly from `OAI` wires, proves Proposition 5.2 (Strassen duality for ordinary tensor powers), proves **Corollary 7.5 (Eqs. 7.19–7.20) in all four directions** for the exact operational supremum $R_k$ (Eq. 2.1) with definitional statement verification (`Statement.lean`), and proves eventual block restrictions $S^{14n} \ge T^{13n+1}$ (`Blocks.lean`) over every field $k$ and every $q \ge 2$ with **zero assumed price caps or geometric hypotheses**.
- **Direct `OAI` CAT(0) Bridge (`CrownJewel1OAIBridge.lean` — 8 receipts: 6 new declarations + 2 upstream `OAI` axiom checks):** Imports `OAI.Computability.VPVNP.WireTensor.SpectralPoint.catZero_embedding` & `tensor_strict_spectral_comparison` and proves Lemma 6.2 (Ptolemy), Corollary 6.3 ($c^2 \le a^2+b^2$), and Theorem 7.4 ($\Lambda Q^{13} \le P^{14}$) unconditionally for every `SpectralPoint k (Fin 4)`.
- **Standalone Suite (`CrownJewel1.lean` — 34 declarations):** Lemma 7.1 ($13/14$ minimum & unique $3:4:5$ minimizer), $7/8$ triangle-inequality-only contrast (`13/14 - 7/8 = 3/56 > 0`), Proposition 7.3, Theorem 7.4, the scalar bounds used in Corollary 7.5, finite-$q$ rectangle separation, combinatorial edge-count & cut-signature equality across all 6 mergers & 7 bipartitions (paired with entry-by-entry tensor checks in Python), injectivity of the chain rank multipliers $(2,6,15,5)$, and Proposition 11.1 (Buneman tree metrics).
- **Python verification.** The standard-library script `verify_crown_jewel_1.py` checks the mergers entry by entry for $q=2,3$ (up to 65,610 nonzeros), computes exact rational squared Schmidt spectra across all seven cuts and checks the $S_4$ action on edge profiles and ranks. The 107,957-point grid, 3,660 Theorem 7.4 samples and eight tree examples use floating-point arithmetic.

## Quick Verification

```bash
bash verify_all.sh
```

### Reproducing the Lean 4.34.1 Builds

`verify_all.sh` verifies the checksums, scans the Lean sources, runs the Python checks and matches the names in `lean_v110_unconditional.stdout` to the source requests. It checks each reported axiom against the allowlist. It does not invoke Lean.

For a fresh build, start in the release directory and set `HARNESS` to a Lake project with the pinned `OAI` sources and dependencies, `leanprover/lean4:v4.34.1` and Mathlib `d13f23b723b8a846827a245b89c10fc7d3f11612`. Run the following in Bash. It writes the 13 local modules to a temporary directory, compares the full output with the recorded receipt and replays each module with `leanchecker`.

```bash
set -euo pipefail
paper="$PWD"
cd "${HARNESS:?Set HARNESS to the Lake harness directory}"
lake build OAI.Computability.VPVNP.WireCATZero \
  OAI.Computability.VPVNP.TensorSpectralComparison \
  OAI.LinearAlgebra.SpectralBooks.SiteTensor.ExtensionMatrix \
  OAI.LinearAlgebra.SpectralBooks.SiteTensor.Nonzero \
  OAI.LinearAlgebra.SpectralBooks.SpectralFlatLaw OAI.Hierarchy.Flat
out="$(mktemp -d)"
libpath="$(lake env printenv LEAN_PATH)"
export LEAN_PATH="$out:$libpath"
modules=(CrownJewel1 CrownJewel1OAIBridge Rate CJ1Rate Blocks Statement
         SiteBridge Rectangle Upper Gap Threshold SharpTarget UnconditionalUpperClose)
for mod in "${modules[@]}"; do
  lean -DwarningAsError=true -R "$paper" -o "$out/$mod.olean" "$paper/$mod.lean"
done | tee "$out/receipts"
cmp "$out/receipts" "$paper/lean_v110_unconditional.stdout"
leanchecker -v "${modules[@]}"
```
