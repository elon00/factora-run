import LeanVerify.Transitions
namespace LeanVerify
def factora_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= factora_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
