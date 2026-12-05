import LeanVerify.Transitions
namespace LeanVerify
def nexusseq_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= nexusseq_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
