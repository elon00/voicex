-- Grounded in voicex (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def voicexUnitCostWei : Nat := 1
def voicexMaxCap : Nat := 10000
def voicexDecimals : Nat := 9
inductive VoicexErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
