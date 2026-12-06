import LeanVerify.Security
namespace LeanVerify
theorem infinite_dimension_manifold_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : infinite_dimension_manifoldMint st amt val = some st') :
    st'.totalSupply <= infinite_dimension_manifoldMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold infinite_dimension_manifoldMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem infinite_dimension_manifold_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : infinite_dimension_manifoldMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold infinite_dimension_manifoldMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
