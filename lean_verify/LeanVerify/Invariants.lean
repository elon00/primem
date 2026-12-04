import LeanVerify.Transitions
namespace LeanVerify
def primemSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= primemMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
