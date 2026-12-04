import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_fixflowSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_fixflowMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
