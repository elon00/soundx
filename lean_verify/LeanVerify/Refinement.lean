import LeanVerify.Correctness
namespace LeanVerify
def soundxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (soundxMint soundxInit 2 (2 * soundxUnitCostWei)).isSome = true := by decide
example : soundxMint { soundxInit with locked := 2 } 1 soundxUnitCostWei = none := by decide
example : soundxAcceptOwner soundxInit 0 = none := by decide
end LeanVerify
