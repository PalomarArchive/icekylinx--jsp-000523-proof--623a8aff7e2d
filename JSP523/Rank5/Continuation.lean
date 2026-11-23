module

public import JSP523.Rank5.ShadowAllocationDiscrete
public import JSP523.Rank5.StarLayerAllocation
public import JSP523.Rank5.StarLayerLoss
public import JSP523.Rank5.RegularizationFinite
public import JSP523.Rank5.RegularizationNatural
public import JSP523.Counting.PrefixCollisionCount
public import JSP523.Counting.PrefixAssignment
public import JSP523.Counting.AssignedPrefixGeometry

@[expose] public section

/-!
# Finite continuation modules

These modules extend the current JSP523 formalization with finite shadow
allocation, regularization, and assigned-prefix collision estimates. Their
remaining manuscript-level hypotheses are documented in
`FORMALIZATION_STATUS.md`; this import does not claim the global theorem.
-/
