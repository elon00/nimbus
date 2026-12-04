import LeanVerify.Transitions
namespace LeanVerify
def nimbusSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= nimbusMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
