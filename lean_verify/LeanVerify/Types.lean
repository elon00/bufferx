-- Grounded in bufferx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def bufferxUnitCostWei : Nat := 100000
def bufferxMaxCap : Nat := 10000
def bufferxDecimals : Nat := 18
inductive BufferxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
