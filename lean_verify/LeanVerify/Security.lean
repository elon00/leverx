import LeanVerify.Invariants
namespace LeanVerify
theorem leverx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : leverxMint st amt val = none := by
  simp [leverxMint, hLock]

theorem leverx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * leverxUnitCostWei) : leverxMint st amt val = none := by
  unfold leverxMint
  simp [Nat.not_le_of_lt hUnder]

theorem leverx_zero_owner_rejected (st : ContractState) :
    leverxAcceptOwner st 0 = none := by
  simp [leverxAcceptOwner]
end LeanVerify
