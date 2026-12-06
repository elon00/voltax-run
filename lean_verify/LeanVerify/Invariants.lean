import LeanVerify.Transitions
namespace LeanVerify
def voltax_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= voltax_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
