import LeanVerify.Invariants
namespace LeanVerify
theorem dewirun_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : dewirun_lensMint st amt val = none := by
  simp [dewirun_lensMint, hLock]

theorem dewirun_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * dewirun_lensUnitCostWei) : dewirun_lensMint st amt val = none := by
  unfold dewirun_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem dewirun_lens_zero_owner_rejected (st : ContractState) :
    dewirun_lensAcceptOwner st 0 = none := by
  simp [dewirun_lensAcceptOwner]
end LeanVerify
