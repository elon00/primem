-- Grounded in primem (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def primemUnitCostWei : Nat := 1
def primemMaxCap : Nat := 10000
def primemDecimals : Nat := 9
inductive PrimemErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
