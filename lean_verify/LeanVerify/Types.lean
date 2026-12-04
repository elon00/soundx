-- Grounded in soundx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def soundxUnitCostWei : Nat := 1
def soundxMaxCap : Nat := 10000
def soundxDecimals : Nat := 9
inductive SoundxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
