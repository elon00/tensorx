import LeanVerify.Transitions
namespace LeanVerify
def tensorxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tensorxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
