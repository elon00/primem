import LeanVerify.Invariants
namespace LeanVerify
theorem primem_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : primemMint st amt val = none := by
  simp [primemMint, hLock]

theorem primem_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * primemUnitCostWei) : primemMint st amt val = none := by
  unfold primemMint
  simp [Nat.not_le_of_lt hUnder]

theorem primem_zero_owner_rejected (st : ContractState) :
    primemAcceptOwner st 0 = none := by
  simp [primemAcceptOwner]
end LeanVerify
