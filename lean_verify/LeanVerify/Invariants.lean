import LeanVerify.Transitions
namespace LeanVerify
def facexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= facexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
