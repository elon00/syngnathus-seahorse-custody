import LeanVerify.Transitions
namespace LeanVerify
def syngnathus_seahorse_custodySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= syngnathus_seahorse_custodyMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
