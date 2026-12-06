-- Grounded in shardx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def shardx_lensUnitCostWei : Nat := 100000
def shardx_lensMaxCap : Nat := 10000
def shardx_lensDecimals : Nat := 18
inductive ShardxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
