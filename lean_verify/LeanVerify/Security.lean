import LeanVerify.Invariants
namespace LeanVerify
theorem jackal_graveyard_pruner_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : jackal_graveyard_prunerMint st amt val = none := by
  simp [jackal_graveyard_prunerMint, hLock]

theorem jackal_graveyard_pruner_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * jackal_graveyard_prunerUnitCostWei) : jackal_graveyard_prunerMint st amt val = none := by
  unfold jackal_graveyard_prunerMint
  simp [Nat.not_le_of_lt hUnder]

theorem jackal_graveyard_pruner_zero_owner_rejected (st : ContractState) :
    jackal_graveyard_prunerAcceptOwner st 0 = none := by
  simp [jackal_graveyard_prunerAcceptOwner]
end LeanVerify
