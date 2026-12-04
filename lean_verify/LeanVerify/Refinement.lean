import LeanVerify.Correctness
namespace LeanVerify
def feedxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (feedxMint feedxInit 2 (2 * feedxUnitCostWei)).isSome = true := by decide
example : feedxMint { feedxInit with locked := 2 } 1 feedxUnitCostWei = none := by decide
example : feedxAcceptOwner feedxInit 0 = none := by decide
end LeanVerify
