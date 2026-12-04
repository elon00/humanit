import LeanVerify.Transitions
namespace LeanVerify
def humanitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= humanitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
