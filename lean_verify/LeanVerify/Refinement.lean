import LeanVerify.Correctness
namespace LeanVerify
def nexusseq_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (nexusseq_gateMint nexusseq_gateInit 2 (2 * nexusseq_gateUnitCostWei)).isSome = true := by decide
example : nexusseq_gateMint { nexusseq_gateInit with locked := 2 } 1 nexusseq_gateUnitCostWei = none := by decide
example : nexusseq_gateAcceptOwner nexusseq_gateInit 0 = none := by decide
end LeanVerify
