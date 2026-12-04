-- Grounded in leverx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def leverxUnitCostWei : Nat := 1
def leverxMaxCap : Nat := 10000
def leverxDecimals : Nat := 9
inductive LeverxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
