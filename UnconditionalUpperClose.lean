import OAI.Hierarchy.Flat
import SharpTarget

namespace SharpTarget
universe u

/-- Unconditional discharge of all four Euclidean rectangle upper bounds, all four
    sharp `13/14` limiting rates, and all four necessary block copy-count inequalities
    (`q^(4*d) < 16384^n` unprimed, `q^(4*d) < 98304^n` primed) over every field `k`,
    using `OAI.Hierarchy.HasSpectralFlat.plane k` from pinned `OAI/Hierarchy/Flat.lean`. -/
theorem unconditional_result (k : Type u) [Field k] : Result k :=
  check k (OAI.Hierarchy.HasSpectralFlat.plane k)

end SharpTarget
#print axioms OAI.Hierarchy.HasSpectralFlat.plane
#print axioms SharpTarget.unconditional_result
