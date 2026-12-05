import LeanVerify.Transitions
namespace LeanVerify
def ciphersrch_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ciphersrch_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
