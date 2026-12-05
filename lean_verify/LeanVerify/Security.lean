import LeanVerify.Invariants
namespace LeanVerify
theorem ciphersrch_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ciphersrch_kitMint st amt val = none := by
  simp [ciphersrch_kitMint, hLock]

theorem ciphersrch_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ciphersrch_kitUnitCostWei) : ciphersrch_kitMint st amt val = none := by
  unfold ciphersrch_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem ciphersrch_kit_zero_owner_rejected (st : ContractState) :
    ciphersrch_kitAcceptOwner st 0 = none := by
  simp [ciphersrch_kitAcceptOwner]
end LeanVerify
