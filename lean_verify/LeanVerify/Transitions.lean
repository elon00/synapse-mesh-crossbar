import LeanVerify.State
namespace LeanVerify
def synapse_mesh_crossbarMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * synapse_mesh_crossbarUnitCostWei then none
  else if st.totalSupply + amount > synapse_mesh_crossbarMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def synapse_mesh_crossbarAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
