import LeanVerify.Correctness
namespace LeanVerify
def voltax_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (voltax_runMint voltax_runInit 2 (2 * voltax_runUnitCostWei)).isSome = true := by decide
example : voltax_runMint { voltax_runInit with locked := 2 } 1 voltax_runUnitCostWei = none := by decide
example : voltax_runAcceptOwner voltax_runInit 0 = none := by decide
end LeanVerify
