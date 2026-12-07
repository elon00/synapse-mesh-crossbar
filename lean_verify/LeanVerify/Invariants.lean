import LeanVerify.Transitions
namespace LeanVerify
def synapse_mesh_crossbarSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= synapse_mesh_crossbarMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
