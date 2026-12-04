import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_fixflow_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_fixflowMint st amt val = none := by
  simp [qmoosa_fixflowMint, hLock]

theorem qmoosa_fixflow_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_fixflowUnitCostWei) : qmoosa_fixflowMint st amt val = none := by
  unfold qmoosa_fixflowMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_fixflow_zero_owner_rejected (st : ContractState) :
    qmoosa_fixflowAcceptOwner st 0 = none := by
  simp [qmoosa_fixflowAcceptOwner]
end LeanVerify
