import LeanVerify.Transitions
namespace LeanVerify
def assetmesh_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= assetmesh_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
