-- Grounded in rollx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def rollxUnitCostWei : Nat := 1
def rollxMaxCap : Nat := 10000
def rollxDecimals : Nat := 9
inductive RollxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
