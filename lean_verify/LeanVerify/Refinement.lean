import LeanVerify.Correctness
namespace LeanVerify
def fusexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (fusexMint fusexInit 2 (2 * fusexUnitCostWei)).isSome = true := by decide
example : fusexMint { fusexInit with locked := 2 } 1 fusexUnitCostWei = none := by decide
example : fusexAcceptOwner fusexInit 0 = none := by decide
end LeanVerify
