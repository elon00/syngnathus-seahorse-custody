import LeanVerify.Correctness
namespace LeanVerify
def syngnathus_seahorse_custodyInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (syngnathus_seahorse_custodyMint syngnathus_seahorse_custodyInit 2 (2 * syngnathus_seahorse_custodyUnitCostWei)).isSome = true := by decide
example : syngnathus_seahorse_custodyMint { syngnathus_seahorse_custodyInit with locked := 2 } 1 syngnathus_seahorse_custodyUnitCostWei = none := by decide
example : syngnathus_seahorse_custodyAcceptOwner syngnathus_seahorse_custodyInit 0 = none := by decide
end LeanVerify
