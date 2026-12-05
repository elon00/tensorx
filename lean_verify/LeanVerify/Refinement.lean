import LeanVerify.Correctness
namespace LeanVerify
def tensorxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tensorxMint tensorxInit 2 (2 * tensorxUnitCostWei)).isSome = true := by decide
example : tensorxMint { tensorxInit with locked := 2 } 1 tensorxUnitCostWei = none := by decide
example : tensorxAcceptOwner tensorxInit 0 = none := by decide
end LeanVerify
