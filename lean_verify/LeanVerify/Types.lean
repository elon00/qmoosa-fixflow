-- Grounded in qmoosa-fixflow (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_fixflowUnitCostWei : Nat := 100000
def qmoosa_fixflowMaxCap : Nat := 10000
def qmoosa_fixflowDecimals : Nat := 18
inductive QmoosaFixflowErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
