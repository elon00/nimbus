-- Grounded in nimbus (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def nimbusUnitCostWei : Nat := 1
def nimbusMaxCap : Nat := 10000
def nimbusDecimals : Nat := 9
inductive NimbusErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
