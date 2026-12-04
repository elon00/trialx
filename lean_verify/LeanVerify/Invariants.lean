import LeanVerify.Transitions
namespace LeanVerify
def trialxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= trialxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
