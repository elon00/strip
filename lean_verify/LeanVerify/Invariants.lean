import LeanVerify.Transitions
namespace LeanVerify
def stripSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= stripMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
