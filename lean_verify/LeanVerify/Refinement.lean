import LeanVerify.Correctness
namespace LeanVerify
def voicexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (voicexMint voicexInit 2 (2 * voicexUnitCostWei)).isSome = true := by decide
example : voicexMint { voicexInit with locked := 2 } 1 voicexUnitCostWei = none := by decide
example : voicexAcceptOwner voicexInit 0 = none := by decide
end LeanVerify
