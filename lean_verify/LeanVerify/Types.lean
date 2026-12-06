-- Grounded in cerebellum-fine-tuner (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def cerebellum_fine_tunerUnitCostWei : Nat := 100000
def cerebellum_fine_tunerMaxCap : Nat := 10000
def cerebellum_fine_tunerDecimals : Nat := 18
inductive CerebellumFineTunerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
