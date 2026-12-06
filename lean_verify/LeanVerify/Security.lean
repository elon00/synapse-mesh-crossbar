import LeanVerify.Invariants
namespace LeanVerify
theorem synapse_mesh_crossbar_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : synapse_mesh_crossbarMint st amt val = none := by
  simp [synapse_mesh_crossbarMint, hLock]

theorem synapse_mesh_crossbar_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * synapse_mesh_crossbarUnitCostWei) : synapse_mesh_crossbarMint st amt val = none := by
  unfold synapse_mesh_crossbarMint
  simp [Nat.not_le_of_lt hUnder]

theorem synapse_mesh_crossbar_zero_owner_rejected (st : ContractState) :
    synapse_mesh_crossbarAcceptOwner st 0 = none := by
  simp [synapse_mesh_crossbarAcceptOwner]
end LeanVerify
