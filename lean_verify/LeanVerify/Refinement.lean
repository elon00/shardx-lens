import LeanVerify.Correctness
namespace LeanVerify
def shardx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (shardx_lensMint shardx_lensInit 2 (2 * shardx_lensUnitCostWei)).isSome = true := by decide
example : shardx_lensMint { shardx_lensInit with locked := 2 } 1 shardx_lensUnitCostWei = none := by decide
example : shardx_lensAcceptOwner shardx_lensInit 0 = none := by decide
end LeanVerify
