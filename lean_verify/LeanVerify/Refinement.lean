import LeanVerify.Correctness
namespace LeanVerify
def stripInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (stripMint stripInit 2 (2 * stripUnitCostWei)).isSome = true := by decide
example : stripMint { stripInit with locked := 2 } 1 stripUnitCostWei = none := by decide
example : stripAcceptOwner stripInit 0 = none := by decide
end LeanVerify
