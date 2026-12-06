import LeanVerify.Invariants
namespace LeanVerify
theorem syngnathus_seahorse_custody_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : syngnathus_seahorse_custodyMint st amt val = none := by
  simp [syngnathus_seahorse_custodyMint, hLock]

theorem syngnathus_seahorse_custody_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * syngnathus_seahorse_custodyUnitCostWei) : syngnathus_seahorse_custodyMint st amt val = none := by
  unfold syngnathus_seahorse_custodyMint
  simp [Nat.not_le_of_lt hUnder]

theorem syngnathus_seahorse_custody_zero_owner_rejected (st : ContractState) :
    syngnathus_seahorse_custodyAcceptOwner st 0 = none := by
  simp [syngnathus_seahorse_custodyAcceptOwner]
end LeanVerify
