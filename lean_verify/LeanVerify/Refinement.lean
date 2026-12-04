import LeanVerify.Correctness
namespace LeanVerify
def primemInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (primemMint primemInit 2 (2 * primemUnitCostWei)).isSome = true := by decide
example : primemMint { primemInit with locked := 2 } 1 primemUnitCostWei = none := by decide
example : primemAcceptOwner primemInit 0 = none := by decide
end LeanVerify
