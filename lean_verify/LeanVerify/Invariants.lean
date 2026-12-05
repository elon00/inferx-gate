import LeanVerify.Transitions
namespace LeanVerify
def inferx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= inferx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
