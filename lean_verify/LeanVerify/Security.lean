import LeanVerify.Invariants
namespace LeanVerify
theorem humanit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : humanitMint st amt val = none := by
  simp [humanitMint, hLock]

theorem humanit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * humanitUnitCostWei) : humanitMint st amt val = none := by
  unfold humanitMint
  simp [Nat.not_le_of_lt hUnder]

theorem humanit_zero_owner_rejected (st : ContractState) :
    humanitAcceptOwner st 0 = none := by
  simp [humanitAcceptOwner]
end LeanVerify
