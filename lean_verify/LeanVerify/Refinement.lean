import LeanVerify.Correctness
namespace LeanVerify
def infinite_dimension_manifoldInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (infinite_dimension_manifoldMint infinite_dimension_manifoldInit 2 (2 * infinite_dimension_manifoldUnitCostWei)).isSome = true := by decide
example : infinite_dimension_manifoldMint { infinite_dimension_manifoldInit with locked := 2 } 1 infinite_dimension_manifoldUnitCostWei = none := by decide
example : infinite_dimension_manifoldAcceptOwner infinite_dimension_manifoldInit 0 = none := by decide
end LeanVerify
