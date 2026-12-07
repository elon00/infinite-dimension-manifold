import LeanVerify.State
namespace LeanVerify
def infinite_dimension_manifoldMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * infinite_dimension_manifoldUnitCostWei then none
  else if st.totalSupply + amount > infinite_dimension_manifoldMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def infinite_dimension_manifoldAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
