-- Grounded in factora-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def factora_runUnitCostWei : Nat := 100000
def factora_runMaxCap : Nat := 10000
def factora_runDecimals : Nat := 18
inductive FactoraRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
