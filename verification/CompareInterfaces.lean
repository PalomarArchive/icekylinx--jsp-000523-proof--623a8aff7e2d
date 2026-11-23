module

import Lean

open Lean

private def comparedDefinitions : List Name :=
  [`JSP523Palomar.HasRepeatedDisjointUnion, `JSP523Palomar.maxAvoiding,
   `JSP523Palomar.forcingThreshold]

private def comparedTheorems : List Name :=
  [`JSP523Palomar.rank_three_upper, `JSP523Palomar.coefficient_one,
   `JSP523Palomar.exact_rank_at_least_four]

private def getDeclaration (data : ModuleData) (moduleName decl : Name) :
    IO ConstantInfo := do
  let some info := data.constants.find? (fun c ↦ c.name == decl)
    | throw <| IO.userError s!"Missing {decl} in {moduleName}"
  return info

private def compareDeclaration (challenge solution solutionPrivate : ModuleData)
    (decl : Name) (isDefinition : Bool) : IO Unit := do
  let c ← getDeclaration challenge `Challenge decl
  let s ← getDeclaration solution `Solution decl
  unless c.levelParams == s.levelParams && c.type == s.type do
    throw <| IO.userError s!"Type or level parameters differ: {decl}"
  if isDefinition then
    let (some cv, some sv) := (c.value?, s.value?)
      | throw <| IO.userError s!"Missing definition body: {decl}"
    unless cv == sv do
      throw <| IO.userError s!"Definition bodies differ: {decl}"
  else
    -- The module's public artifact can elide theorem proofs. Check the private
    -- artifact for the proof corresponding to the public statement.
    let proof ← getDeclaration solutionPrivate `Solution decl
    unless (c.isTheorem || c.isAxiom) && proof.isTheorem && proof.type == s.type do
      throw <| IO.userError s!"Expected a Challenge statement and a proved Solution theorem: {decl}"
  IO.println s!"MATCH {decl}"

public def main (args : List String) : IO Unit := do
  let [challengePath, solutionPath] := args
    | throw (IO.userError "Expected paths to Challenge.olean and Solution.olean")
  -- Read the two compiled declarations independently of their imports.
  let (c, _) ← Lean.readModuleData challengePath
  let parts ← Lean.readModuleDataParts #[solutionPath, solutionPath ++ ".server",
    solutionPath ++ ".private"]
  let some (s, _) := parts[0]?
    | throw <| IO.userError "Missing public Solution module data"
  let some (sPrivate, _) := parts[2]?
    | throw <| IO.userError "Missing private Solution module data"
  for decl in comparedDefinitions do
    compareDeclaration c s sPrivate decl true
  for decl in comparedTheorems do
    compareDeclaration c s sPrivate decl false
