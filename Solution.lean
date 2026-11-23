module

public import Mathlib.Analysis.Asymptotics.AsymptoticEquivalent
public import Mathlib.Data.Finset.Lattice.Fold
public import Mathlib.Data.Finset.Powerset
public import Mathlib.Data.Nat.Choose.Basic
public import JSP523.MainTheorem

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

private theorem repeated_iff_jsp {V : Type*} [DecidableEq V]
    (H : Finset (Finset V)) :
    HasRepeatedDisjointUnion H ↔ JSP523.ContainsForbiddenQuad H := by
  constructor
  · rintro ⟨A, B, C, D, hA, hB, hC, hD,
      hAB, hAC, hAD, hBC, hBD, hCD, hdAB, hdCD, hu⟩
    exact ⟨A, B, C, D, hA, hB, hC, hD,
      ⟨⟨hAB, hAC, hAD, hBC, hBD, hCD⟩, hdAB, hdCD, hu⟩⟩
  · rintro ⟨A, B, C, D, hA, hB, hC, hD, h⟩
    exact ⟨A, B, C, D, hA, hB, hC, hD,
      h.distinct.ab, h.distinct.ac, h.distinct.ad,
      h.distinct.bc, h.distinct.bd, h.distinct.cd, h.disjAB, h.disjCD, h.sameUnion⟩

private theorem maxAvoiding_eq (n r : ℕ) :
    maxAvoiding n r = JSP523.maxAvoidingCard (Finset.univ : JSP523.Edge (Fin n)) r := by
  classical
  unfold maxAvoiding JSP523.maxAvoidingCard JSP523.admissibleFamilies
  congr 1
  ext H
  simp only [Finset.mem_filter, JSP523.admissible_iff_no_forbidden, repeated_iff_jsp]

private theorem forcingThreshold_eq (n r : ℕ) :
    forcingThreshold n r = JSP523.maxAvoidingCard (Finset.univ : JSP523.Edge (Fin n)) r + 1 := by
  rw [forcingThreshold, maxAvoiding_eq]

example (n r : ℕ) :
    JSP523.IsForcingThreshold (Finset.univ : JSP523.Edge (Fin n)) r (forcingThreshold n r) ∧
      ∀ k, JSP523.IsForcingThreshold (Finset.univ : JSP523.Edge (Fin n)) r k →
        forcingThreshold n r ≤ k := by
  rw [forcingThreshold_eq]
  exact JSP523.forcing_threshold_exact Finset.univ r

/-- Every three-uniform avoiding family has at most `n.choose 2` edges. -/
theorem rank_three_upper (n : ℕ) : maxAvoiding n 3 ≤ n.choose 2 := by
  simpa only [maxAvoiding_eq] using JSP523.rank_three_max_avoiding_card_le_choose_two n

/-- Erdős #643(ii): the least forcing threshold has coefficient one for
each fixed rank at least three. -/
theorem coefficient_one (r : ℕ) (hr : 3 ≤ r) :
    Asymptotics.IsEquivalent atTop
      (fun n ↦ (forcingThreshold n r : ℝ))
      (fun n ↦ (n.choose (r - 1) : ℝ)) := by
  apply Asymptotics.isEquivalent_of_tendsto_one
  change Tendsto (fun n : ℕ ↦ (forcingThreshold n r : ℝ) / (n.choose (r - 1) : ℝ))
    atTop (nhds 1)
  simpa only [forcingThreshold_eq] using
    JSP523.coefficient_one_forcing_density r hr

/-- For each fixed rank at least four, the avoiding maximum is given by
the displayed exact formula for all sufficiently large ground sets. -/
theorem exact_rank_at_least_four (r : ℕ) (hr : 4 ≤ r) :
    ∀ᶠ n : ℕ in atTop,
      maxAvoiding n r = (n - 1).choose (r - 1) + (n - 1) / r := by
  simpa only [maxAvoiding_eq] using JSP523.eventually_fixed_rank_at_least_four_max_exact r hr

end JSP523Palomar

#print axioms JSP523Palomar.rank_three_upper
#print axioms JSP523Palomar.coefficient_one
#print axioms JSP523Palomar.exact_rank_at_least_four
#print axioms JSP523Palomar.HasRepeatedDisjointUnion
#print axioms JSP523Palomar.maxAvoiding
#print axioms JSP523Palomar.forcingThreshold
