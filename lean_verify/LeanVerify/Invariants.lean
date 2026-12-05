import LeanVerify.Transitions
namespace LeanVerify
def dewirun_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= dewirun_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
