import LeanVerify.Transitions
namespace LeanVerify
def rollxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= rollxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
