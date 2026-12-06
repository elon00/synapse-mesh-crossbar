-- Grounded in synapse-mesh-crossbar (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def synapse_mesh_crossbarUnitCostWei : Nat := 100000
def synapse_mesh_crossbarMaxCap : Nat := 10000
def synapse_mesh_crossbarDecimals : Nat := 18
inductive SynapseMeshCrossbarErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
