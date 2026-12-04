import LeanVerify.Transitions
namespace LeanVerify
def feedxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= feedxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
