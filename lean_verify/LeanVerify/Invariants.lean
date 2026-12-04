import LeanVerify.Transitions
namespace LeanVerify
def bufferxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bufferxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
