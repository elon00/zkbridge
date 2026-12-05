-- Grounded in zkbridge (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def zkbridgeUnitCostWei : Nat := 100000
def zkbridgeMaxCap : Nat := 10000
def zkbridgeDecimals : Nat := 18
inductive ZkbridgeErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
