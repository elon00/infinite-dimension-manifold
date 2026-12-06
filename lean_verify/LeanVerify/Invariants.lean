import LeanVerify.Transitions
namespace LeanVerify
def infinite_dimension_manifoldSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= infinite_dimension_manifoldMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
