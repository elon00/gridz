import LeanVerify.Correctness
namespace LeanVerify
def gridzInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (gridzMint gridzInit 2 (2 * gridzUnitCostWei)).isSome = true := by decide
example : gridzMint { gridzInit with locked := 2 } 1 gridzUnitCostWei = none := by decide
example : gridzAcceptOwner gridzInit 0 = none := by decide
end LeanVerify
