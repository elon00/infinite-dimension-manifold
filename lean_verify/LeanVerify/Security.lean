import LeanVerify.Invariants
namespace LeanVerify
theorem infinite_dimension_manifold_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : infinite_dimension_manifoldMint st amt val = none := by
  simp [infinite_dimension_manifoldMint, hLock]

theorem infinite_dimension_manifold_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * infinite_dimension_manifoldUnitCostWei) : infinite_dimension_manifoldMint st amt val = none := by
  unfold infinite_dimension_manifoldMint
  simp [Nat.not_le_of_lt hUnder]

theorem infinite_dimension_manifold_zero_owner_rejected (st : ContractState) :
    infinite_dimension_manifoldAcceptOwner st 0 = none := by
  simp [infinite_dimension_manifoldAcceptOwner]
end LeanVerify
