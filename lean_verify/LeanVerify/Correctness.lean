import LeanVerify.Security
namespace LeanVerify
theorem synapse_mesh_crossbar_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : synapse_mesh_crossbarMint st amt val = some st') :
    st'.totalSupply <= synapse_mesh_crossbarMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold synapse_mesh_crossbarMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem synapse_mesh_crossbar_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : synapse_mesh_crossbarMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold synapse_mesh_crossbarMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
