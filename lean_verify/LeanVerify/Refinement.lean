import LeanVerify.Correctness
namespace LeanVerify
def chainxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (chainxMint chainxInit 2 (2 * chainxUnitCostWei)).isSome = true := by decide
example : chainxMint { chainxInit with locked := 2 } 1 chainxUnitCostWei = none := by decide
example : chainxAcceptOwner chainxInit 0 = none := by decide
end LeanVerify
