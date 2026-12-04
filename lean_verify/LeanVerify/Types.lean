-- Grounded in humanit (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def humanitUnitCostWei : Nat := 1
def humanitMaxCap : Nat := 10000
def humanitDecimals : Nat := 9
inductive HumanitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
