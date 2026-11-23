module

public import Mathlib.Analysis.Asymptotics.AsymptoticEquivalent
public import Mathlib.Data.Finset.Lattice.Fold
public import Mathlib.Data.Finset.Powerset
public import Mathlib.Data.Nat.Choose.Basic

/-!
# Erdős Problem #643, part (ii), and extremal bounds

An `r`-uniform hypergraph is a finite family of `r`-element subsets of `Fin n`.
The forbidden configuration consists of two distinct partitions of one set
into two disjoint edges, represented by four pairwise distinct family members.
The supremum in `maxAvoiding` ranges over the avoiding families. This finite
collection contains the empty family, so the supremum is its maximum edge
count, and adding one gives the least forcing threshold.

The three results are the upper bound for triples at every `n`, asymptotic
equivalence for the threshold as `n` tends to infinity at each fixed `r ≥ 3`,
and the exact maximum for all sufficiently large `n` at each fixed `r ≥ 4`.
The eventual cutoff may depend on `r`, and the quotient in the exact formula
is natural-number division.

Mathematical proof, manuscript, and original Lean formalization by Yilin Liu.
-/

@[expose] public section

open Filter

namespace JSP523Palomar

/-- Four pairwise distinct members, disjoint within the two indicated pairs,
with the same two unions. -/
def HasRepeatedDisjointUnion {V : Type*} [DecidableEq V]
    (H : Finset (Finset V)) : Prop :=
  ∃ A B C D : Finset V,
    A ∈ H ∧ B ∈ H ∧ C ∈ H ∧ D ∈ H ∧
    A ≠ B ∧ A ≠ C ∧ A ≠ D ∧ B ≠ C ∧ B ≠ D ∧ C ≠ D ∧
    Disjoint A B ∧ Disjoint C D ∧ A ∪ B = C ∪ D

/-- The maximum cardinality of an avoiding uniform family on `Fin n`. -/
noncomputable def maxAvoiding (n r : ℕ) : ℕ := by
  classical
  exact
    (((Finset.univ : Finset (Fin n)).powersetCard r).powerset.filter
      fun H ↦ ¬ HasRepeatedDisjointUnion H).sup Finset.card

/-- The least cardinality forcing the repeated union. -/
noncomputable def forcingThreshold (n r : ℕ) : ℕ := maxAvoiding n r + 1

/-- Every three-uniform avoiding family has at most `n.choose 2` edges. -/
theorem rank_three_upper (n : ℕ) : maxAvoiding n 3 ≤ n.choose 2 := by
  sorry

/-- Erdős #643(ii): the least forcing threshold has coefficient one for
each fixed rank at least three. -/
theorem coefficient_one (r : ℕ) (hr : 3 ≤ r) :
    Asymptotics.IsEquivalent atTop
      (fun n ↦ (forcingThreshold n r : ℝ))
      (fun n ↦ (n.choose (r - 1) : ℝ)) := by
  sorry

/-- For each fixed rank at least four, the avoiding maximum is given by
the displayed exact formula for all sufficiently large ground sets. -/
theorem exact_rank_at_least_four (r : ℕ) (hr : 4 ≤ r) :
    ∀ᶠ n : ℕ in atTop,
      maxAvoiding n r = (n - 1).choose (r - 1) + (n - 1) / r := by
  sorry

end JSP523Palomar
