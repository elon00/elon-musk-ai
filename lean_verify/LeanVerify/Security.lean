import LeanVerify.Invariants
namespace LeanVerify
theorem elon_musk_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : elon_musk_aiMint st amt val = none := by
  simp [elon_musk_aiMint, hLock]

theorem elon_musk_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * elon_musk_aiUnitCostWei) : elon_musk_aiMint st amt val = none := by
  unfold elon_musk_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem elon_musk_ai_zero_owner_rejected (st : ContractState) :
    elon_musk_aiAcceptOwner st 0 = none := by
  simp [elon_musk_aiAcceptOwner]
end LeanVerify
