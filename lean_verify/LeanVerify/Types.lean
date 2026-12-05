-- Grounded in nexusseq-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def nexusseq_gateUnitCostWei : Nat := 100000
def nexusseq_gateMaxCap : Nat := 10000
def nexusseq_gateDecimals : Nat := 18
inductive NexusseqGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
