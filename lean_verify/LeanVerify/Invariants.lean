import LeanVerify.Transitions
namespace LeanVerify
def raidenx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= raidenx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
