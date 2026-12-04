import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_fixflowInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_fixflowMint qmoosa_fixflowInit 2 (2 * qmoosa_fixflowUnitCostWei)).isSome = true := by decide
example : qmoosa_fixflowMint { qmoosa_fixflowInit with locked := 2 } 1 qmoosa_fixflowUnitCostWei = none := by decide
example : qmoosa_fixflowAcceptOwner qmoosa_fixflowInit 0 = none := by decide
end LeanVerify
