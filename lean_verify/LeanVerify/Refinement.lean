import LeanVerify.Correctness
namespace LeanVerify
def rollxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (rollxMint rollxInit 2 (2 * rollxUnitCostWei)).isSome = true := by decide
example : rollxMint { rollxInit with locked := 2 } 1 rollxUnitCostWei = none := by decide
example : rollxAcceptOwner rollxInit 0 = none := by decide
end LeanVerify
