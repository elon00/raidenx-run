import LeanVerify.Correctness
namespace LeanVerify
def raidenx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (raidenx_runMint raidenx_runInit 2 (2 * raidenx_runUnitCostWei)).isSome = true := by decide
example : raidenx_runMint { raidenx_runInit with locked := 2 } 1 raidenx_runUnitCostWei = none := by decide
example : raidenx_runAcceptOwner raidenx_runInit 0 = none := by decide
end LeanVerify
