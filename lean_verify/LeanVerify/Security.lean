import LeanVerify.Invariants
namespace LeanVerify
theorem rollx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : rollxMint st amt val = none := by
  simp [rollxMint, hLock]

theorem rollx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * rollxUnitCostWei) : rollxMint st amt val = none := by
  unfold rollxMint
  simp [Nat.not_le_of_lt hUnder]

theorem rollx_zero_owner_rejected (st : ContractState) :
    rollxAcceptOwner st 0 = none := by
  simp [rollxAcceptOwner]
end LeanVerify
