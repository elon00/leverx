import LeanVerify.Transitions
namespace LeanVerify
def leverxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= leverxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
