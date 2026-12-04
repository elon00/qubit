-- Grounded in qubit (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def qubitUnitCostWei : Nat := 1
def qubitMaxCap : Nat := 10000
def qubitDecimals : Nat := 9
inductive QubitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
