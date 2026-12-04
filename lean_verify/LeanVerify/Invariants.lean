import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_rwa_t_bills_testsSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_rwa_t_bills_testsMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
