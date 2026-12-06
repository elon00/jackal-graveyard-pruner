-- Grounded in jackal-graveyard-pruner (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def jackal_graveyard_prunerUnitCostWei : Nat := 100000
def jackal_graveyard_prunerMaxCap : Nat := 10000
def jackal_graveyard_prunerDecimals : Nat := 18
inductive JackalGraveyardPrunerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
