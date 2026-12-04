import LeanVerify.Correctness
namespace LeanVerify
def leverxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (leverxMint leverxInit 2 (2 * leverxUnitCostWei)).isSome = true := by decide
example : leverxMint { leverxInit with locked := 2 } 1 leverxUnitCostWei = none := by decide
example : leverxAcceptOwner leverxInit 0 = none := by decide
end LeanVerify
