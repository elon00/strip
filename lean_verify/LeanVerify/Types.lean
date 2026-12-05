-- Grounded in strip (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def stripUnitCostWei : Nat := 1
def stripMaxCap : Nat := 10000
def stripDecimals : Nat := 9
inductive StripErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
