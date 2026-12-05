import LeanVerify.Transitions
namespace LeanVerify
def aigate_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= aigate_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
