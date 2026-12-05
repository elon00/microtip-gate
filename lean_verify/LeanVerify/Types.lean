-- Grounded in microtip-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def microtip_gateUnitCostWei : Nat := 100000
def microtip_gateMaxCap : Nat := 10000
def microtip_gateDecimals : Nat := 18
inductive MicrotipGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
