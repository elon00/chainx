import LeanVerify.Transitions
namespace LeanVerify
def chainxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= chainxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
