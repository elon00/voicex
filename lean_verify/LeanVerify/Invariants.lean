import LeanVerify.Transitions
namespace LeanVerify
def voicexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= voicexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
