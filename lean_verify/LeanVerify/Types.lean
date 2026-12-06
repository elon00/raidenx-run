-- Grounded in raidenx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def raidenx_runUnitCostWei : Nat := 100000
def raidenx_runMaxCap : Nat := 10000
def raidenx_runDecimals : Nat := 18
inductive RaidenxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
