import LeanVerify.Correctness
namespace LeanVerify
def trialxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (trialxMint trialxInit 2 (2 * trialxUnitCostWei)).isSome = true := by decide
example : trialxMint { trialxInit with locked := 2 } 1 trialxUnitCostWei = none := by decide
example : trialxAcceptOwner trialxInit 0 = none := by decide
end LeanVerify
