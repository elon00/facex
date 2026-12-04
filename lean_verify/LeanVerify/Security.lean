import LeanVerify.Invariants
namespace LeanVerify
theorem facex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : facexMint st amt val = none := by
  simp [facexMint, hLock]

theorem facex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * facexUnitCostWei) : facexMint st amt val = none := by
  unfold facexMint
  simp [Nat.not_le_of_lt hUnder]

theorem facex_zero_owner_rejected (st : ContractState) :
    facexAcceptOwner st 0 = none := by
  simp [facexAcceptOwner]
end LeanVerify
