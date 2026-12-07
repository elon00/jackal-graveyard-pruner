import LeanVerify.Security
namespace LeanVerify
theorem jackal_graveyard_pruner_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : jackal_graveyard_prunerMint st amt val = some st') :
    st'.totalSupply <= jackal_graveyard_prunerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold jackal_graveyard_prunerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem jackal_graveyard_pruner_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : jackal_graveyard_prunerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold jackal_graveyard_prunerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
