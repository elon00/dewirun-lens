import LeanVerify.Correctness
namespace LeanVerify
def dewirun_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (dewirun_lensMint dewirun_lensInit 2 (2 * dewirun_lensUnitCostWei)).isSome = true := by decide
example : dewirun_lensMint { dewirun_lensInit with locked := 2 } 1 dewirun_lensUnitCostWei = none := by decide
example : dewirun_lensAcceptOwner dewirun_lensInit 0 = none := by decide
end LeanVerify
