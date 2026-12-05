-- Grounded in inferx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def inferx_gateUnitCostWei : Nat := 100000
def inferx_gateMaxCap : Nat := 10000
def inferx_gateDecimals : Nat := 18
inductive InferxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
