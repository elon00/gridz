-- Grounded in gridz (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def gridzUnitCostWei : Nat := 1
def gridzMaxCap : Nat := 10000
def gridzDecimals : Nat := 9
inductive GridzErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
