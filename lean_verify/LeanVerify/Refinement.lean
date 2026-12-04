import LeanVerify.Correctness
namespace LeanVerify
def nimbusInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (nimbusMint nimbusInit 2 (2 * nimbusUnitCostWei)).isSome = true := by decide
example : nimbusMint { nimbusInit with locked := 2 } 1 nimbusUnitCostWei = none := by decide
example : nimbusAcceptOwner nimbusInit 0 = none := by decide
end LeanVerify
