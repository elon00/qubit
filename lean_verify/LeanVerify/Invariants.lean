import LeanVerify.Transitions
namespace LeanVerify
def qubitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qubitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
