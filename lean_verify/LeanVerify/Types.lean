-- Grounded in aigate-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def aigate_gateUnitCostWei : Nat := 100000
def aigate_gateMaxCap : Nat := 10000
def aigate_gateDecimals : Nat := 18
inductive AigateGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
