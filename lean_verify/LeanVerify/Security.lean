import LeanVerify.Invariants
namespace LeanVerify
theorem tensorx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tensorxMint st amt val = none := by
  simp [tensorxMint, hLock]

theorem tensorx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tensorxUnitCostWei) : tensorxMint st amt val = none := by
  unfold tensorxMint
  simp [Nat.not_le_of_lt hUnder]

theorem tensorx_zero_owner_rejected (st : ContractState) :
    tensorxAcceptOwner st 0 = none := by
  simp [tensorxAcceptOwner]
end LeanVerify
