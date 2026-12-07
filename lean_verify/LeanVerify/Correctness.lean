import LeanVerify.Security
namespace LeanVerify
theorem syngnathus_seahorse_custody_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : syngnathus_seahorse_custodyMint st amt val = some st') :
    st'.totalSupply <= syngnathus_seahorse_custodyMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold syngnathus_seahorse_custodyMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem syngnathus_seahorse_custody_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : syngnathus_seahorse_custodyMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold syngnathus_seahorse_custodyMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
