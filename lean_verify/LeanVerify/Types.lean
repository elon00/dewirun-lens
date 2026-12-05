-- Grounded in dewirun-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def dewirun_lensUnitCostWei : Nat := 100000
def dewirun_lensMaxCap : Nat := 10000
def dewirun_lensDecimals : Nat := 18
inductive DewirunLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
