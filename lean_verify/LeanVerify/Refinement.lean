import LeanVerify.Correctness
namespace LeanVerify
def aigate_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (aigate_gateMint aigate_gateInit 2 (2 * aigate_gateUnitCostWei)).isSome = true := by decide
example : aigate_gateMint { aigate_gateInit with locked := 2 } 1 aigate_gateUnitCostWei = none := by decide
example : aigate_gateAcceptOwner aigate_gateInit 0 = none := by decide
end LeanVerify
