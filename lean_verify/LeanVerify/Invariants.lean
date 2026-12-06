import LeanVerify.Transitions
namespace LeanVerify
def jackal_graveyard_prunerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= jackal_graveyard_prunerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
