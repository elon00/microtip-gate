import LeanVerify.Transitions
namespace LeanVerify
def microtip_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= microtip_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
