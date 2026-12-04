import LeanVerify.Correctness
namespace LeanVerify
def qubitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qubitMint qubitInit 2 (2 * qubitUnitCostWei)).isSome = true := by decide
example : qubitMint { qubitInit with locked := 2 } 1 qubitUnitCostWei = none := by decide
example : qubitAcceptOwner qubitInit 0 = none := by decide
end LeanVerify
