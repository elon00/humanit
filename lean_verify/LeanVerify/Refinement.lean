import LeanVerify.Correctness
namespace LeanVerify
def humanitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (humanitMint humanitInit 2 (2 * humanitUnitCostWei)).isSome = true := by decide
example : humanitMint { humanitInit with locked := 2 } 1 humanitUnitCostWei = none := by decide
example : humanitAcceptOwner humanitInit 0 = none := by decide
end LeanVerify
