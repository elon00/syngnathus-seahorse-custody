-- Grounded in syngnathus-seahorse-custody (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def syngnathus_seahorse_custodyUnitCostWei : Nat := 100000
def syngnathus_seahorse_custodyMaxCap : Nat := 10000
def syngnathus_seahorse_custodyDecimals : Nat := 18
inductive SyngnathusSeahorseCustodyErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
