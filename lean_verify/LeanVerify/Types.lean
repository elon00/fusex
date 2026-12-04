-- Grounded in fusex (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def fusexUnitCostWei : Nat := 1
def fusexMaxCap : Nat := 10000
def fusexDecimals : Nat := 9
inductive FusexErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
