-- Grounded in qmoosa-rwa-t-bills-tests (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_rwa_t_bills_testsUnitCostWei : Nat := 100000
def qmoosa_rwa_t_bills_testsMaxCap : Nat := 10000
def qmoosa_rwa_t_bills_testsDecimals : Nat := 18
inductive QmoosaRwaTBillsTestsErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
