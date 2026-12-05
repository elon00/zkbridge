import LeanVerify.Transitions
namespace LeanVerify
def zkbridgeSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= zkbridgeMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
