import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_rwa_t_bills_tests_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_rwa_t_bills_testsMint st amt val = none := by
  simp [qmoosa_rwa_t_bills_testsMint, hLock]

theorem qmoosa_rwa_t_bills_tests_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_rwa_t_bills_testsUnitCostWei) : qmoosa_rwa_t_bills_testsMint st amt val = none := by
  unfold qmoosa_rwa_t_bills_testsMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_rwa_t_bills_tests_zero_owner_rejected (st : ContractState) :
    qmoosa_rwa_t_bills_testsAcceptOwner st 0 = none := by
  simp [qmoosa_rwa_t_bills_testsAcceptOwner]
end LeanVerify
