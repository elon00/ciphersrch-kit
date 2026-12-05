-- Grounded in ciphersrch-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def ciphersrch_kitUnitCostWei : Nat := 100000
def ciphersrch_kitMaxCap : Nat := 10000
def ciphersrch_kitDecimals : Nat := 18
inductive CiphersrchKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
