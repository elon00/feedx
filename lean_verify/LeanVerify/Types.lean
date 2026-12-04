-- Grounded in feedx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def feedxUnitCostWei : Nat := 1
def feedxMaxCap : Nat := 10000
def feedxDecimals : Nat := 9
inductive FeedxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
