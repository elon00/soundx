import LeanVerify.Transitions
namespace LeanVerify
def soundxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= soundxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
