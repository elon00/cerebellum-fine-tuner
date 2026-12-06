import LeanVerify.Transitions
namespace LeanVerify
def cerebellum_fine_tunerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= cerebellum_fine_tunerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
