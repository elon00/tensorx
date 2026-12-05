-- Grounded in tensorx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tensorxUnitCostWei : Nat := 100000
def tensorxMaxCap : Nat := 10000
def tensorxDecimals : Nat := 18
inductive TensorxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
