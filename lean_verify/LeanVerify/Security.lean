import LeanVerify.Invariants
namespace LeanVerify
theorem voicex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : voicexMint st amt val = none := by
  simp [voicexMint, hLock]

theorem voicex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * voicexUnitCostWei) : voicexMint st amt val = none := by
  unfold voicexMint
  simp [Nat.not_le_of_lt hUnder]

theorem voicex_zero_owner_rejected (st : ContractState) :
    voicexAcceptOwner st 0 = none := by
  simp [voicexAcceptOwner]
end LeanVerify
