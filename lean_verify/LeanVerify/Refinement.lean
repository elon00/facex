import LeanVerify.Correctness
namespace LeanVerify
def facexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (facexMint facexInit 2 (2 * facexUnitCostWei)).isSome = true := by decide
example : facexMint { facexInit with locked := 2 } 1 facexUnitCostWei = none := by decide
example : facexAcceptOwner facexInit 0 = none := by decide
end LeanVerify
