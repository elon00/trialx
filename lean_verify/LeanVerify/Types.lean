-- Grounded in trialx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def trialxUnitCostWei : Nat := 1
def trialxMaxCap : Nat := 10000
def trialxDecimals : Nat := 9
inductive TrialxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
