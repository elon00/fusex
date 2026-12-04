import LeanVerify.Transitions
namespace LeanVerify
def fusexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fusexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
