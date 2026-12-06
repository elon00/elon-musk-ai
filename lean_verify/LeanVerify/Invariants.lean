import LeanVerify.Transitions
namespace LeanVerify
def elon_musk_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= elon_musk_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
