import LeanVerify.Transitions
namespace LeanVerify
def gridzSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= gridzMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
