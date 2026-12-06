import LeanVerify.Correctness
namespace LeanVerify
def jackal_graveyard_prunerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (jackal_graveyard_prunerMint jackal_graveyard_prunerInit 2 (2 * jackal_graveyard_prunerUnitCostWei)).isSome = true := by decide
example : jackal_graveyard_prunerMint { jackal_graveyard_prunerInit with locked := 2 } 1 jackal_graveyard_prunerUnitCostWei = none := by decide
example : jackal_graveyard_prunerAcceptOwner jackal_graveyard_prunerInit 0 = none := by decide
end LeanVerify
