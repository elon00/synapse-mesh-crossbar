import LeanVerify.Correctness
namespace LeanVerify
def synapse_mesh_crossbarInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (synapse_mesh_crossbarMint synapse_mesh_crossbarInit 2 (2 * synapse_mesh_crossbarUnitCostWei)).isSome = true := by decide
example : synapse_mesh_crossbarMint { synapse_mesh_crossbarInit with locked := 2 } 1 synapse_mesh_crossbarUnitCostWei = none := by decide
example : synapse_mesh_crossbarAcceptOwner synapse_mesh_crossbarInit 0 = none := by decide
end LeanVerify
